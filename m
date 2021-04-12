From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xscreensaver: 5.44 -> 6.00
Date: Mon, 12 Apr 2021 13:18:16 +0000
Message-ID: <119189.rc611619991@nixpkgs.nixlore.dev>
In-Reply-To: <119189.patch.56490749add1@nixpkgs.nixlore.dev>
References: <119189@nixpkgs.nixlore.dev> <119189.patch.56490749add1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119189#discussion_r611619991
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/xscreensaver/default.nix b/pkgs/misc/screensavers/xscreensaver/default.nix
> @@ -1,58 +1,45 @@
> [...]
> -          [ EncodeLocale HTTPDate HTTPMessage IOSocketSSL
> -            LWP LWPProtocolHttps MozillaCA NetHTTP
> -            NetSSLeay TryTiny URI
> -          ])}'
> -  ''
> -  + lib.optionalString forceInstallAllHacks ''
> +  postInstall = lib.optionalString forceInstallAllHacks ''
>      make -C hacks/glx dnalogo

```suggestion
    make -j$NIX_BUILD_CORES -C hacks/glx dnalogo
```
