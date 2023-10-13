From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311: fix cross to/from musl
Date: Fri, 13 Oct 2023 09:42:03 +0000
Message-ID: <260641.r1676125872@nixpkgs.nixlore.dev>
In-Reply-To: <260641@nixpkgs.nixlore.dev>
References: <260641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260641#pullrequestreview-1676125872
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When merged into `staging-next`:
```
nix eval -f. python3.outPath --argstr system x86_64-darwin
error: infinite recursion encountered

       at /home/vcunat/nix/pkgs-1/pkgs/stdenv/generic/make-derivation.nix:344:7:

          343|       depsBuildBuild              = lib.elemAt (lib.elemAt dependencies 0) 0;
          344|       nativeBuildInputs           = lib.elemAt (lib.elemAt dependencies 0) 1;
             |       ^
          345|       depsBuildTarget             = lib.elemAt (lib.elemAt dependencies 0) 2;
```
