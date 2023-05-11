From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS: add `system.checks`
Date: Thu, 11 May 2023 18:07:17 +0000
Message-ID: <231316.rc1191529115@nixpkgs.nixlore.dev>
In-Reply-To: <231316.patch.5bdf63819b38@nixpkgs.nixlore.dev>
References: <231316@nixpkgs.nixlore.dev> <231316.patch.5bdf63819b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231316#discussion_r1191529115
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -363,14 +378,18 @@ in
>            fi
>          '';
>  
> -    system.systemBuilderArgs = lib.optionalAttrs (config.system.forbiddenDependenciesRegex != "") {
> +    system.systemBuilderArgs = {
> +      passedChecks = concatStringsSep " " config.system.checks;

Where is `passedChecks` use?
