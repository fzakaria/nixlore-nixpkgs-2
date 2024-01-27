From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pygobject: don't propagate cairo dev dependencies
Date: Sat, 27 Jan 2024 17:28:54 +0000
Message-ID: <252613.rc1468538500@nixpkgs.nixlore.dev>
In-Reply-To: <252613.patch.e0d3d074ab4e@nixpkgs.nixlore.dev>
References: <252613@nixpkgs.nixlore.dev> <252613.patch.e0d3d074ab4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252613#discussion_r1468538500
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygobject/3.nix b/pkgs/development/python-modules/pygobject/3.nix
> @@ -42,15 +42,15 @@ buildPythonPackage rec {
>    ];
>  
>    buildInputs = [
> -    # # .so files link to this
> +    cairo
> +    # .so files link to this

The comment is true also for cairo. But perhaps the comment is redundant – why else would we add stuff `buildInputs`.
