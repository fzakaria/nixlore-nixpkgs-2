From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Sat, 11 Jun 2022 11:21:29 +0000
Message-ID: <177272.rc895011476@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r895011476
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -117,6 +116,16 @@ let
> [...]
> +  hasWarning = attrs: (attrs.meta.issues or []) != [];
> +
> +  ignoreWarningsDefaultPredicate = x: builtins.elem (getName x) (config.ignoreWarningsPackages or []);
> +  ignoreWarningsPredicate = x: (config.ignoreWarningsPredicate or ignoreWarningsDefaultPredicate) x;
> +
> +  hasIgnoredWarning = attrs:
> +    !(hasWarning attrs) ||
> +    ignoreWarningsPredicate attrs ||

I'd like to add a trace-level warning for when `!hasWarnings &&  ignoreWarningsPredicate` to help people keep their allow list clean. However, this would mean that `ignoreWarningsPredicate` gets evaluated for every single derivation (compared to only `hasWarning` at the moment). Should I be concerned about performance here?
