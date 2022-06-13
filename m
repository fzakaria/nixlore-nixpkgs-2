From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Mon, 13 Jun 2022 12:49:27 +0000
Message-ID: <177272.rc895678228@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc895115121@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc895115121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r895678228
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -117,6 +116,16 @@ let
>    showLicense = showLicenseOrSourceType;
>    showSourceType = showLicenseOrSourceType;
>  
> +  hasWarning = attrs: (attrs.meta.issues or []) != [];
> +
> +  ignoreWarningsDefaultPredicate = x: builtins.elem (getName x) (config.ignoreWarningsPackages or []);
> +  ignoreWarningsPredicate = x: (config.ignoreWarningsPredicate or ignoreWarningsDefaultPredicate) x;

I've seen that file, but I got confused because I couldn't find `allowInsecurePredicate` and other related options in there.
