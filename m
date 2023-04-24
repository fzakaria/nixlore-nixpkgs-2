From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildLuaPackage: enable __structuredAttrs rocks
Date: Mon, 24 Apr 2023 16:03:27 +0000
Message-ID: <224553.rc1175502684@nixpkgs.nixlore.dev>
In-Reply-To: <224553.patch.30a70671f49d@nixpkgs.nixlore.dev>
References: <224553@nixpkgs.nixlore.dev> <224553.patch.30a70671f49d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224553#discussion_r1175502684
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-lua-package.nix b/pkgs/development/interpreters/lua-5/build-lua-package.nix
> @@ -167,7 +167,7 @@ let
>      wrapLuaPrograms
>    '' + attrs.postFixup or "";
>  
> -  installPhase = attrs.installPhase or ''

> I am sorry if this broke your workflow but the fixes are trivial in comparison

I understand it's an impactful/breaking change to the builder in general, the only part I really take issue with here is that no care or attention was given to preserving input attrs.

The lines with `or`/`++`/`//` like this one (and all the others: meta, passthru, buildInputs, installPhase, checkPhase, etc) were removed while they could've just been left as-is - this leaves the function incorrect and less flexible than it was before, for no benefit or change. It's just silly to remove lines unrelated to your changes that serve a purpose :disappointed:
