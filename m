From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Sun, 12 Jun 2022 06:17:28 +0000
Message-ID: <177272.rc895115121@nixpkgs.nixlore.dev>
In-Reply-To: <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.patch.08d0536146a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r895115121
X-GitHub-Login: roberth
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

Please add to `pkgs/top-level/config.nix`, where you can also set the default and a description for the [config options reference in the manual](https://nixos.org/manual/nixpkgs/unstable/#opt-enableParallelBuildingByDefault).
