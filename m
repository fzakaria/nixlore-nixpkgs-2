From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whalebird: 4.5.4 -> 4.6.0, add aarch64 support
Date: Mon, 06 Jun 2022 02:57:41 +0000
Message-ID: <176476.rc889789668@nixpkgs.nixlore.dev>
In-Reply-To: <176476.patch.b5ad148a637e@nixpkgs.nixlore.dev>
References: <176476@nixpkgs.nixlore.dev> <176476.patch.b5ad148a637e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176476#discussion_r889789668
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/whalebird/default.nix b/pkgs/applications/misc/whalebird/default.nix
> @@ -1,17 +1,35 @@
> [...]
>  , nodePackages, alsa-lib, gtk3, libdbusmenu, libxshmfence, mesa, nss }:
>  
> +let
> +  desktopItem = makeDesktopItem {
> +    desktopName = "Whalebird";
> +    genericName = "An Electron based Mastodon client for Windows, Mac and Linux";
> +    categories = [ "Network" ];
> +    exec = "opt/Whalebird/whalebird";

```suggestion
    exec = "$out/bin/whalebird";
```

Please point the exec to `$out/bin` instead, as you are already wrapping the binary.
