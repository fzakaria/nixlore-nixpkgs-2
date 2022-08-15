From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta.nix: Add package warnings
Date: Mon, 15 Aug 2022 13:38:32 +0000
Message-ID: <177272.rc945747750@nixpkgs.nixlore.dev>
In-Reply-To: <177272.rc895115121@nixpkgs.nixlore.dev>
References: <177272@nixpkgs.nixlore.dev> <177272.rc895115121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177272#discussion_r945747750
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

> `(config.ignoreWarningsPredicate or ignoreWarningsDefaultPredicate)`

On second reading, `ignoreWarningsPredicate` will always be `config.ignoreWarningsPredicate`, because having an option for it means that it always exists.

Your logic (including "Note that `ignoreWarningsPackages` is only checked if `ignoreWarningsPredicate` is not specified.) can be specified entirely in the option:

```nix
mkOption {
  default = ignoreWarningsDefaultPredicate;
}
```

> the getName helper function from check-meta.nix. Of course I could duplicate/inline it there, but

Would be good to have this in lib. That way users can also try it in the repl for troubleshooting.

Turns out `getName` already exists. `getNameAndVersion` would be more appropriate anyway.
