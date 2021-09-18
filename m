From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: awscli2: uninstallable on unstable, can't find s3transfer<0.5.0,>=0.4.2
Date: Sat, 18 Sep 2021 22:51:04 +0000
Message-ID: <138470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138470
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm installing awscli2 on nixos unstable (rev 0e575a459e4c3a96264e7a10373ed738ec1d708f), and I am receiving a weird new error, probably due to a dependency change or patch.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build awscli2 on the given nixpkgs rev
2. Error message:
```
error: builder for '/nix/store/23x78c9qz76qykicf3ra6xyqqzq3fm9g-awscli2-2.2.30.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./awscli-2.2.30-py2.py3-none-any.whl
       > Requirement already satisfied: awscrt==0.11.24 in /nix/store/ig2pl8l60hx2vbrmk107a2qgafhva507-python3.9-awscrt-0.11.24/lib/python3.9/site-packages (from awscli==2.2.30) (0.11.24)
       > Requirement already satisfied: docutils in /nix/store/cdq184vfqrvvcsmwd19q4kjcgiyqf8ry-python3.9-docutils-0.17.1/lib/python3.9/site-packages (from awscli==2.2.30) (0.17.1)
       > Requirement already satisfied: ruamel.yaml in /nix/store/5xpidhk2ca8dlwcyk6a1l0z288m4qdar-python3.9-ruamel.yaml-0.17.16/lib/python3.9/site-packages (from awscli==2.2.30) (0.17.16)
       > ERROR: Could not find a version that satisfies the requirement s3transfer<0.5.0,>=0.4.2 (from awscli) (from versions: none)
       > ERROR: No matching distribution found for s3transfer<0.5.0,>=0.4.2
```
### Expected behavior

awscli2 builds.

### Additional context
This is new due to the recent s3transfer version bump to 0.5.0. [According to the awscli2 requirements.txt](https://github.com/aws/aws-cli/blob/45b0063b2d0b245b17a57fd9eebd9fcc87c4426a/requirements.txt#L2-L6), awscli2 and botocore & s3transfer are developed in lockstep, so we probably have to do the same as we [do for botocore](https://github.com/NixOS/nixpkgs/blob/0e575a459e4c3a96264e7a10373ed738ec1d708f/pkgs/tools/admin/awscli2/default.nix#L13-L20) and pin the s3transfer version.

### Notify maintainers

@bhipple @davegallant

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - nixpkgs: `/nix/store/npgpi8bip0qsh860rr3z6qrq5iwr04sd-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/138470
