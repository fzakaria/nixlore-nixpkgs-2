From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/defaults: init
Date: Wed, 18 Nov 2020 00:29:02 +0000
Message-ID: <101127.rc525615187@nixpkgs.nixlore.dev>
In-Reply-To: <101127.rc525611077@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev> <101127.rc525611077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127#discussion_r525615187
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -336,10 +336,16 @@ rec {
> [...]
>      };
>  
> -    shellPackage = package // {
> -      check = x: (package.check x) && (hasAttr "shellPath" x);
> +    packageWithAttr = type: attr: package // {
> +      name = "${type}Package";
> +      description = "${type} package";
> +      check = x: package.check x && hasAttr attr x;

I think the most meaningful error message we're likely to end up with is "package with the passthru ${attr}", and I'm unsure as to whether that's any more clear than the error that's already produced.
