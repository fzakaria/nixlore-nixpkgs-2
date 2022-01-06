From: "jdheyburn" <jdheyburn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: services.restic: Add option for starting restic backup after systemd unit completes
Date: Thu, 06 Jan 2022 07:28:14 +0000
Message-ID: <153689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153689
X-GitHub-Login: jdheyburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Looking to see if anyone else in restic community sees value in allowing for an option in the config to invoke a restic backup After the conclusion of another service.

Example use case: chaining restic backups sequentially so as to not overload the OS or other resources.

```nix
  services.restic.backups.my-backup = {
     # removed for brevity
     serviceConfig = {
       after  = [ "some-other-service.service" ];
     };
  };
```

### Steps to reproduce
N/A


## Technical details

N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153689
