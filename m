From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdall-gui: fix darwin build
Date: Sun, 16 May 2021 11:16:25 +0000
Message-ID: <123215.rc633078543@nixpkgs.nixlore.dev>
In-Reply-To: <123215.patch.9a3a359e1b38@nixpkgs.nixlore.dev>
References: <123215@nixpkgs.nixlore.dev> <123215.patch.9a3a359e1b38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123215#discussion_r633078543
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/heimdall/default.nix b/pkgs/tools/misc/heimdall/default.nix
> @@ -14,10 +14,10 @@ mkDerivation {
> [...]
> -  buildInputs = [
> -    zlib libusb1
> -  ] ++ lib.optional enableGUI qtbase;
> -  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ zlib libusb1 ]
> +    ++ lib.optional enableGUI qtbase;
> +  nativeBuildInputs = [ cmake ]
> +    ++ lib.optional enableGUI wrapQtAppsHook;

```suggestion
```
I think `wrapQtApps` should already be available due to the use of `libsForQt5.mkDerivation`.
