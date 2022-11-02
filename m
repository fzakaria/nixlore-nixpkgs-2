From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2022-10-24T18-35-07Z -> 2022-10-29T06-21-33Z
Date: Wed, 02 Nov 2022 18:23:48 +0000
Message-ID: <198575.c1301046953@nixpkgs.nixlore.dev>
In-Reply-To: <198575@nixpkgs.nixlore.dev>
References: <198575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198575#issuecomment-1301046953
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken the module, I just updated and get:
```
× minio.service - Minio Object Storage
     Loaded: loaded (/etc/systemd/system/minio.service; enabled; preset: enabled)
     Active: failed (Result: exit-code) since Wed 2022-11-02 19:22:56 CET; 20s ago
   Duration: 768ms
    Process: 362940 ExecStart=/nix/store/8jv8bxzfxcs7l22shjmgz4pb3lffc827-minio-2022-10-29T06-21-33Z/bin/minio server --json --address 192.168.7.4:9000 --console-address 192.168.7.4:9001 --config-dir=/mnt/data/minio/config /mnt/data/minio/data (code=exited, status=1/FAILURE)
   Main PID: 362940 (code=exited, status=1/FAILURE)
         IP: 257B in, 196B out
        CPU: 1.013s

Nov 02 19:22:55 birne systemd[1]: Started Minio Object Storage.
Nov 02 19:22:56 birne minio[362940]: {"level":"FATAL","errKind":"","time":"2022-11-02T18:22:56.203200891Z","message":"Invalid arguments specified","error":{"message":"Invalid arguments specified","source":["cmd/prepare-storage.go:290:cmd.waitForFormatErasure()"]}}
```

The problem is `--config-dir` which has been deprecated:  https://lab.uberspace.de/guide_minio/#minio-flags
```
--config-dir value, -C value  [DEPRECATED] path to legacy configuration directory (default: "/home/isabell/.minio") 
```
