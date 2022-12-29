From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio: Module broken for existing users due to legacy `fs` backend no longer being supported
Date: Thu, 29 Dec 2022 19:17:13 +0000
Message-ID: <199318.c1367533816@nixpkgs.nixlore.dev>
In-Reply-To: <199318@nixpkgs.nixlore.dev>
References: <199318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199318#issuecomment-1367533816
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The steps listed by @bachp worked for me aswell, but they only copy the data and not the configuration from minio such as users, policies, access keys and buckets. For that there are a few more steps listed in the [minio migration guide](https://min.io/docs/minio/windows/operations/install-deploy-manage/migrate-fs-gateway.html#procedure)

This is what I did, leaving it documented here in case anyone comes along and has to do it on nixos:

The following assumes minio is listening on localhost and you have `minio-client` available (e.g. via `nix-shell -p minio-client`)

0. Set `services.minio.package = pkgs.mino_legacy_fs;` so the existing minio starts

1. Create alias. The access key and secrets key are the same as the environment variables `MINIO_ROOT_USER`  and `MINIO_ROOT_PASSWORD`. I called the instance `myminio` here.
```
mc alias set myminio http://127.0.0.1:9000 access-key my-secret-key
```
2. Export data to local folder
```
mkdir ./minio-export
mc mirror myminio ./minio-export
```
3a. Export configuration
```
mc admin config export myminio > config.txt
```
3b. Fix configuration. With a text-editor remove all occurances of `replication_priority=auto`, the value seems to be depreated and the import will fail otherwise.

4. Export bucket metadata
```
mc admin cluster bucket export myminio
```
5. Export IAM settings
```
mc admin cluster iam export myminio
```
6. Set services.minio.package = pkgs.mino; and start new configuration with a new data-dir and config-dir set

7. Import everything
```
mc admin config import myminio < config.txt
mc admin cluster bucket import myminio cluster-metadata.zip
mc admin cluster iam import myminio alias-iam-info.zip
```
7. I had to copy over the buckets data individually.
Do `mc mirror ./minio-export/bucket1 myminio/bucket1` for each bucket.

Hope it helps someone, took me a bit to get it working.
