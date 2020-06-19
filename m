From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python3.pkgs.aws-sam-cli not longer installs via nixpkgs unstable
Date: Fri, 19 Jun 2020 23:19:04 +0000
Message-ID: <91132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91132
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was attempting to update my Nix environment and I noticed `aws-sam-cli` was failing to build.
It seems that one of its dependencies, `boto3` was failing to resolve. Seems that [a few days ago the version was bumped to a newer version](https://github.com/NixOS/nixpkgs/commit/19a01f3b5c60d9ad38a60a08fb1cc76352f49cee) without updating `botocore` as well as is noted in the comment next to the version.

I can only assume this broke stuff, but I'm new to Nix and can only guess this is the issue.

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-env --install python3.8-boto3`

**Expected behavior**
The package installs

**Current Behavior**
Fails to build with error:
```
Finished executing setuptoolsBuildPhase
installing
Executing pipInstallPhase
/build/boto3-1.13.23/dist /build/boto3-1.13.23
Processing ./boto3-1.13.23-py2.py3-none-any.whl
Requirement already satisfied: jmespath<1.0.0,>=0.7.1 in /nix/store/0vk0gk32sfflvqkk02idsd1lv72j4vik-python3.8-jmespath-0.9.5/lib/python3.8/site-packages (from boto3==1.13.23) (0.9.5)
Requirement already satisfied: s3transfer<0.4.0,>=0.3.0 in /nix/store/f055iykbyb45vgbrh177fm5ga4l32901-python3.8-s3transfer-0.3.3/lib/python3.8/site-packages (from boto3==1.13.23) (0.3.3)
ERROR: Could not find a version that satisfies the requirement botocore<1.17.0,>=1.16.23 (from boto3==1.13.23) (from versions: none)
ERROR: No matching distribution found for botocore<1.17.0,>=1.16.23 (from boto3==1.13.23)
builder for '/nix/store/li6s8dl2sb90q2gwcz4vi63cgyzlyfn1-python3.8-boto3-1.13.23.drv' failed with exit code 1
error: build of '/nix/store/li6s8dl2sb90q2gwcz4vi63cgyzlyfn1-python3.8-boto3-1.13.23.drv' failed
```
**Notify maintainers**
@FRidh
@copumpkin
@NeQuissimus
@OmnipotentEntity
@thefloweringash
@joelthompson
@PsyanticY
@flokli

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.0-7634-generic, Pop!_OS, 20.04 LTS`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(david): `"home-manager, nixpkgs-20.09pre230366.1357624fa9e"`
 - nixpkgs: `/home/david/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
aws-sam-cli
aws-sam-translator
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/91132
