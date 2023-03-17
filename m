From: "yrichardcrak" <yrichardcrak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ssm-agent
Date: Fri, 17 Mar 2023 19:50:07 +0000
Message-ID: <221717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221717
X-GitHub-Login: yrichardcrak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Fresh EC2 instance with NixOS AMI. Tried 22.11 and 21.11, both give same results
2. notice the last build line has a 20 minute timeout, so left it running 20+ minutes to no avail...

### Build log
```
Agent Version: 3.0.755.0cp -p /build/go/src/github.com/aws/amazon-ssm-agent/VERSION /build/go/src/github.com/aws/amazon-ssm-agent/bin/
SSM Agent release build
rm -rf /build/go/src/github.com/aws/amazon-ssm-agent/vendor/pkg
go test -gcflags "-N -l" -timeout 20m -tags=integration github.com/aws/amazon-ssm-agent/agent/...

```
### Additional context

doesn't seem to build. Can't ctrl+c out of the build. Instance seems to lose internet connection during the build process because can no longer SSH back into the instance

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[root@ip-*-*-*-*:~]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.19, NixOS, 23.05 (Stoat), 23.05pre464932.bf209075b75`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221717
