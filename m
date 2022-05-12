From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhd2vl: fix the tests
Date: Thu, 12 May 2022 07:39:08 +0000
Message-ID: <172443.rc871047896@nixpkgs.nixlore.dev>
In-Reply-To: <172443.rc870582749@nixpkgs.nixlore.dev>
References: <172443@nixpkgs.nixlore.dev> <172443.rc870582749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172443#discussion_r871047896
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/vhd2vl/default.nix b/pkgs/applications/science/electronics/vhd2vl/default.nix
> @@ -19,12 +19,8 @@ stdenv.mkDerivation rec {
>    };
>  
>    patches = lib.optionals (!stdenv.isAarch64) [

Yeah, the weird behavior (which predates this PR) is confirmed: the patch to the tests **must** be applied on x86_64 and **must not** be applied on aarch64.

Apparently the parenthesization algorithm of iverilog's pretty-printer depends on the architecture.  Wut.

However figuring out why this hack (which predates this PR) is necessary is probably not something to be done during ZHF.
