From: "codygman" <codygman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Microsoft teams in latest unstable reports libffmpeg.so: cannot open shared object file
Date: Fri, 11 Jun 2021 13:53:09 +0000
Message-ID: <126598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126598
X-GitHub-Login: codygman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**NOTE**: This issue is fixed in nixpkgs/master

**Describe the bug**

```
devos2  big-mass-of-changes 「↪ 𝚫 📁 」  ⎔ on  (us-east-1) 
❯ realpath $(which teams)
/nix/store/576181p30qf5all4sca3aga51adqrdbc-teams-1.4.00.7556/bin/teams

devos2  big-mass-of-changes 「↪ 𝚫 📁 」  ⎔ on  (us-east-1) 
❯ teams
/run/current-system/sw/bin/teams: error while loading shared libraries: libffmpeg.so: cannot open shared object file: No such file or directory
```

Here's the relevant part of my flake lock file:

```
    "nixos": {
      "locked": {
        "lastModified": 1622966049,
        "narHash": "sha256-6g+28v94ISkVk9TBSsITVOnB2slK8plieWPIF2jo/l0=",
        "owner": "NixOS",
        "repo": "nixpkgs",
        "rev": "fbfb79400a08bf754e32b4d4fc3f7d8f8055cf94",
        "type": "github"
      },
      "original": {
        "id": "nixpkgs",
        "ref": "nixos-unstable",
        "type": "indirect"
      }
    },
```

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
devos2  big-mass-of-changes 「↪ 𝚫 📁 」  ⎔ on  (us-east-1) 
✖130 ❯ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/4cbfz95883qj70siyfj0jnal71hdrpsy-bash-interactive-4.4-p23-dev
copying path '/nix/store/4cbfz95883qj70siyfj0jnal71hdrpsy-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.40, NixOS, 21.11.20210606.fbfb794 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210601_5985b8b`
 - channels(root): `"nixos-21.03pre257780.e9158eca70a"`
 - channels(cody): `""`
 - nixpkgs: `/nix/store/wfn9j2a5499gmfrms3l366r839918g2h-source`

```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126598
