From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmw: 0.47.0 -> 0.48.0
Date: Mon, 02 Oct 2023 14:11:57 +0000
Message-ID: <245433.rc1342747152@nixpkgs.nixlore.dev>
In-Reply-To: <245433.rc1330309302@nixpkgs.nixlore.dev>
References: <245433@nixpkgs.nixlore.dev> <245433.rc1330309302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245433#discussion_r1342747152
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
> @@ -1,79 +1,73 @@
> [...]
> -      rev = version;
> -      sha256 = "sha256-uQ4X8F8nmagbcFh0KexrmnhHIXFSB3A1CCnjPVeHL3Q=";
> -    };
> -    patches = [];
> -    cmakeFlags = (old.cmakeFlags or []) ++ [
> +  bullet' = bullet.overrideDerivation (old: {
> +    cmakeFlags = (old.cmakeFlags or [ ]) ++ [
> +      "-Wno-dev"

I am not. I just copy-pasted it blindly from @peterhoeg, as I presume they know what they are doing.
