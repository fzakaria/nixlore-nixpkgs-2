From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] texlive: create scope
Date: Sun, 20 Aug 2023 20:24:46 +0000
Message-ID: <250416.rc1299430625@nixpkgs.nixlore.dev>
In-Reply-To: <250416.patch.628ac6ebb20a@nixpkgs.nixlore.dev>
References: <250416@nixpkgs.nixlore.dev> <250416.patch.628ac6ebb20a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250416#discussion_r1299430625
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -478,12 +478,14 @@ let
>      texliveBinaries = bin;
>    };
>  
> -  tl = lib.mapAttrs (pname: { revision, extraRevision ? "", ... }@args:
> +  texlivePackages = lib.makeScope newScope (self: lib.mapAttrs (pname: { revision, extraRevision ? "", ... }@args:

To understand: why do we need `newScope` here (as opposed to `(x: x)`)? The only difference seems to be the attribute `callPackage`, which we do not use, after all. Everybody else seems to be using `makeScope newScope`.
