From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add ELFvx ABIs for PowerPC64
Date: Fri, 16 Sep 2022 03:26:36 +0000
Message-ID: <182807.rc972581056@nixpkgs.nixlore.dev>
In-Reply-To: <182807.patch.a8447c2d2eaa@nixpkgs.nixlore.dev>
References: <182807@nixpkgs.nixlore.dev> <182807.patch.a8447c2d2eaa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182807#discussion_r972581056
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -257,8 +259,6 @@ let
>        crossSystem = {
>          isStatic = true;
>          parsed = makeMuslParsedPlatform stdenv.hostPlatform.parsed;
> -      } // lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") {
> -        gcc.abi = "elfv2";

@OPNA2608, if you need a quick fix, the root cause is the deletion of these two lines in 82ff1f5db12f862e226e84254e54a10879f1629b.
