From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] texlive: create scope
Date: Sun, 20 Aug 2023 23:11:24 +0000
Message-ID: <250416.rc1299450096@nixpkgs.nixlore.dev>
In-Reply-To: <250416.rc1299430625@nixpkgs.nixlore.dev>
References: <250416@nixpkgs.nixlore.dev> <250416.rc1299430625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250416#discussion_r1299450096
X-GitHub-Login: apfelkuchen6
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

if we don't need/want callPackage, we could use 
```suggestion
  texlivePackages = lib.makeExtensible (self: lib.mapAttrs (pname: { revision, extraRevision ? "", ... }@args:
```
In this case, the "extender"-attribute is called `extend` instead of `overrideScope'`.
Edit: there also is `lib.makeExtensibleWithCustomName`. 

I don't really see why you would want to use `id` instead of `newScope` -- eval time should be identical due to the lazy nature of nix and using `id` will  result in "broken" callPackage and newScope attributes.
