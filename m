From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add support for ARM variants
Date: Sat, 17 Apr 2021 07:15:45 +0000
Message-ID: <119683.rc615219868@nixpkgs.nixlore.dev>
In-Reply-To: <119683.patch.4c7ba3fa1ce7@nixpkgs.nixlore.dev>
References: <119683@nixpkgs.nixlore.dev> <119683.patch.4c7ba3fa1ce7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119683#discussion_r615219868
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -501,6 +502,7 @@ rec {
>            pure = writeText "${baseName}-config.json" (builtins.toJSON {
>              inherit created config;
>              architecture = defaultArch;
> +            variant = if defaultVariant != "" then "v${defaultVariant}" else null;

According to the manifest spec, this field is "optional", not "nullable". Let's be safe and use `// optionalAttrs` for this.
