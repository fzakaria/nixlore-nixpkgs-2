From: "Cynerd" <Cynerd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix cross compilation for armv7l
Date: Mon, 08 Jul 2024 12:55:20 +0000
Message-ID: <220204.rc1668580974@nixpkgs.nixlore.dev>
In-Reply-To: <220204.rc1662662078@nixpkgs.nixlore.dev>
References: <220204@nixpkgs.nixlore.dev> <220204.rc1662662078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220204#discussion_r1668580974
X-GitHub-Login: Cynerd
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

Ok.. in my eyes, it makes it a bit more complex, but ok. There is also an option to just always use a wrapper because, for the native build, it will work as well.
