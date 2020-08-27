From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make pkgsStatic set "static" argument to true
Date: Thu, 27 Aug 2020 14:44:01 +0000
Message-ID: <96223.rc478473566@nixpkgs.nixlore.dev>
In-Reply-To: <96223.r476788329@nixpkgs.nixlore.dev>
References: <96223@nixpkgs.nixlore.dev> <96223.r476788329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96223#discussion_r478473566
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -43,6 +43,10 @@ self: super: let
>      # ++ optional (super.stdenv.hostPlatform.libc == "glibc") ((flip overrideInStdenv) [ self.stdenv.glibc.static ])
>    ;
>  
> +  exposeStatic = super: super // {
> +    targetPlatform = super.targetPlatform // { isStatic = true; };

So we shouldn't be overriding `*Platform` in overlays, for a number of obscure reasons.

Instead, we should change the definition of `pkgsStatic` to include `isStatic = true;` in the `crossSystem` argument to Nixpkgs.

That, and the `pkgs/stdenv/cross/default.nix` line I already pointed out above, and are the only places `static.nix` is used. The fancier defaulting suggestion I made ensures that latter is already in sync with the use of the overlay, so changing `pkgsCross` like so is the only other fixup needed.
