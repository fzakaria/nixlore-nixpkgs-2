From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: build-support/fetchgit: fails with repository containing submodules when enabling `leaveGitDir` and `fetchSubmodules`
Date: Thu, 17 Aug 2023 03:19:42 +0000
Message-ID: <240797.c1681550155@nixpkgs.nixlore.dev>
In-Reply-To: <240797@nixpkgs.nixlore.dev>
References: <240797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240797#issuecomment-1681550155
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this issue in the following case:

```nix
pname = "appimagelauncher";
  version = "3.0.0-alpha-1";

  src = fetchFromGitHub {
    owner = "TheAssassin";
    repo = pname;
    rev = "v${version}";
    fetchSubmodules = true;
    leaveDotGit = true;
    hash = "";
  };
```
```
=> nix shell pkgs#nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.4.7-zen1, NixOS, 23.11 (Tapir), 23.11.20230810.ce5e4a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/store/63s5a8i5vsrf5wkmfzvk5hyiim24p2jr-source`
```
