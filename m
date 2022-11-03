From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minio: Module broken for existing users due to legacy `fs` backend no longer being supported
Date: Thu, 03 Nov 2022 10:00:53 +0000
Message-ID: <199318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199318
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The [minio module](https://github.com/NixOS/nixpkgs/blob/950e2db322d7f12a8bf1a7620f84bf432f6c6b94/nixos/modules/services/web-servers/minio.nix) is currently broken and fails to start with this error:
```
× minio.service - Minio Object Storage
     Loaded: loaded (/etc/systemd/system/minio.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Wed 2022-11-02 19:22:56 CET; 15h ago
   Duration: 768ms
    Process: 362940 ExecStart=/nix/store/8jv8bxzfxcs7l22shjmgz4pb3lffc827-minio-2022-10-29T06-21-33Z/bin/minio server --json --address 192.168.7.4:9000 --console-address 192.168.7.4:9001 --config-dir=/mnt/data/minio/config /mnt/data/minio/data (code=exited, status=1/FAILURE)
   Main PID: 362940 (code=exited, status=1/FAILURE)
         IP: 257B in, 196B out
        CPU: 1.013s

Nov 02 19:22:55 birne systemd[1]: Started Minio Object Storage.
Nov 02 19:22:56 birne minio[362940]: {"level":"FATAL","errKind":"","time":"2022-11-02T18:22:56.203200891Z","message":"Invalid arguments specified","error":{"message":"Invalid arguments specified","source":["cmd/prepare-storage.go:290:cmd.waitForFormatErasure()"]}}
```
The problem seems to be `--config-dir` which is [no longer supported](https://lab.uberspace.de/guide_minio/#minio-flags), there might be other changes apart from it, there seem to have been some changes in the CLI upstream.

### Steps To Reproduce
Steps to reproduce the behavior:
1. enable minio, e.g.:
```nix
    services.minio = {
      enable = true;
      configDir = "/mnt/data/minio/config";
    };
```
3. rebuild
4. systemctl status minio.service

### Expected behavior
Minio is running

### Notify maintainers
@bachp @superherointj 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.67, NixOS, 22.11 (Raccoon), 22.11.20221031.d40fea9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/store/c2la594kmk73rs39s8x9k49bmlmxshi5-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/199318
