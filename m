From: "aaronpkelly" <aaronpkelly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs builds different on my system, compared to inside a docker container
Date: Sun, 23 Apr 2023 22:54:12 +0000
Message-ID: <227804.c1519187006@nixpkgs.nixlore.dev>
In-Reply-To: <227804@nixpkgs.nixlore.dev>
References: <227804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227804#issuecomment-1519187006
X-GitHub-Login: aaronpkelly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@RaitoBezarius here's what I get inside the `nixos/nix` docker container
```
bash-5.1# nix-shell -p nix-info --run "nix-info -m"
  - system: `"x86_64-linux"`
 - host os: `Linux 6.1.24`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
 ```
 I don't know how useful that is, so I tried an alternative approach using `niv`. Here's the version of nixpkgs on my machine:
```
$ niv init
$ niv show
nixpkgs
  branch: release-21.05
  description: Nix Packages collection
  homepage:
  owner: NixOS
  repo: nixpkgs
  rev: 5f244caea76105b63d826911b2a1563d33ff1cdc
  sha256: 1xlgynfw9svy7nvh9nkxsxdzncv9hg99gbvbwv3gmrhmzc3sar75
  type: tarball
  url: https://github.com/NixOS/nixpkgs/archive/5f244caea76105b63d826911b2a1563d33ff1cdc.tar.gz
  url_template: https://github.com/<owner>/<repo>/archive/<rev>.tar.gz
```
And inside the docker container:
```
[nix-shell:/nix/var/nix/profiles/per-user/root/channels/nixpkgs]# niv init
[nix-shell:/nix/var/nix/profiles/per-user/root/channels/nixpkgs]# niv show
nixpkgs
  branch: release-21.05
  description: Nix Packages collection
  homepage:
  owner: NixOS
  repo: nixpkgs
  rev: 5f244caea76105b63d826911b2a1563d33ff1cdc
  sha256: 1xlgynfw9svy7nvh9nkxsxdzncv9hg99gbvbwv3gmrhmzc3sar75
  type: tarball
  url: https://github.com/NixOS/nixpkgs/archive/5f244caea76105b63d826911b2a1563d33ff1cdc.tar.gz
  url_template: https://github.com/<owner>/<repo>/archive/<rev>.tar.gz
```
