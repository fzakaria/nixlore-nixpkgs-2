From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Tue, 18 Apr 2023 15:13:33 +0000
Message-ID: <226218.rc1170190567@nixpkgs.nixlore.dev>
In-Reply-To: <226218.rc1170098271@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.rc1170098271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1170190567
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -62,20 +165,13 @@ stdenv.mkDerivation rec {
> [...]
> -    "--with-x=yes"
> -    "--with-gui=xlib,fb"
> -    "--enable-m17nlib" #character encodings
> -  ] ++ lib.optionals stdenv.isDarwin [
> -    "--with-gui=quartz"
> +    (withFeaturesList "type-engines" enableTypeEngines)
> +    (withFeaturesList "tools" enableTools)
> +    (withFeaturesList "gui" enableGuis)

> This might be a bit overkill/too abstract.
> 
> I didn't know lib.withFeature before though, so perhaps it's more obvious if you do.

I don't think it's possible to write these functions with less code. We _can_ merge the two functions above, to be 1 function. I did that in my rebased branch.
