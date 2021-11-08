From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php: Implement overrideAttrs that composes with buildEnv/withExtensions
Date: Mon, 08 Nov 2021 20:37:55 +0000
Message-ID: <144564.rc745074764@nixpkgs.nixlore.dev>
In-Reply-To: <144564.patch.968d18045263@nixpkgs.nixlore.dev>
References: <144564@nixpkgs.nixlore.dev> <144564.patch.968d18045263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144564#discussion_r745074764
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
> @@ -129,6 +140,7 @@ let
>              passthru = php.passthru // {
>                buildEnv = mkBuildEnv allArgs allExtensionFunctions;
>                withExtensions = mkWithExtensions allArgs allExtensionFunctions;
> +              overrideAttrs = f: (generic (filteredArgs // { phpAttrsOverrides = composeOverrides (filteredArgs.phpAttrsOverrides or (attrs: {})) f; })).buildEnv { inherit extensions extraConfig; };

This feels way too long and deeply nested to be a one-liner.
