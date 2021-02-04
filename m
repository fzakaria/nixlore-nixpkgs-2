From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-spicified: init
Date: Thu, 04 Feb 2021 17:54:07 +0000
Message-ID: <111946.rc570427599@nixpkgs.nixlore.dev>
In-Reply-To: <111946.patch.4ba5b6e107e0@nixpkgs.nixlore.dev>
References: <111946@nixpkgs.nixlore.dev> <111946.patch.4ba5b6e107e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111946#discussion_r570427599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/spotify-spicified/default.nix b/pkgs/applications/audio/spotify-spicified/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +    lineBreakConcat (makeLnCommands "Apps" thirdParyCustomApps);
> +
> +  injectCssOrDribblish = boolToString (isDribblish || injectCss);
> +  replaceColorsOrDribblish = boolToString (isDribblish || replaceColors);
> +  overwriteAssetsOrDribblish = boolToString (isDribblish || overwriteAssets);
> +
> +  extensionString = pipeConcat
> +    ((if isDribblish then [ "dribbblish.js" ] else [ ]) ++ enabledExtensions);

```suggestion
    ((lib.optionals isDribblish [ "dribbblish.js" ]) ++ enabledExtensions);
```
