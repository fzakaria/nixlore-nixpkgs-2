From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Tue, 02 Jul 2024 14:38:27 +0000
Message-ID: <220204.rc1662662078@nixpkgs.nixlore.dev>
In-Reply-To: <220204.patch.10af55134640@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev> <220204.patch.10af55134640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#discussion_r1662662078
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
> @@ -126,7 +127,8 @@ let
>  
>      pos = builtins.unsafeGetAttrPos "version" args;
>  
> -    inherit patches;
> +    patches = patches
> +      ++ (lib.optional isCrossBitness ./add-qemu-wrapper-support.patch);

I’m not really a fan of conditional patches. Can we apply the patch unconditionally (and replace `MAYBE_WRAPPER` with an empty string if we are not using an emulator)?
