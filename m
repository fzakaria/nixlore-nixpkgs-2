From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] maintainers/scripts/update.nix: Add support for auto-commiting changes
Date: Sun, 20 Sep 2020 12:24:03 +0000
Message-ID: <98304.rc491686452@nixpkgs.nixlore.dev>
In-Reply-To: <98304.patch.74a5bb4041bb@nixpkgs.nixlore.dev>
References: <98304@nixpkgs.nixlore.dev> <98304.patch.74a5bb4041bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98304#discussion_r491686452
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
> @@ -132,19 +136,28 @@ let
> [...]
> +  packageData = { package, attrPath }: {
>      name = package.name;
>      pname = lib.getName package;
> -    updateScript = map builtins.toString (lib.toList package.updateScript);
> +    oldVersion = lib.getVersion package;
> +    updateScript = map builtins.toString (lib.toList (package.updateScript.command or package.updateScript));
> +    supportedFeatures = package.updateScript.supportedFeatures or [];
> +    attrPath = package.updateScript.attrPath or attrPath;

It'd be nice if this were documented.
