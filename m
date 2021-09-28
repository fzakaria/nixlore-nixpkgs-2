From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] roon-{bridge,server}: use stable src urls
Date: Tue, 28 Sep 2021 18:41:15 +0000
Message-ID: <139664.rc717865346@nixpkgs.nixlore.dev>
In-Reply-To: <139664.patch.affef156d169@nixpkgs.nixlore.dev>
References: <139664@nixpkgs.nixlore.dev> <139664.patch.affef156d169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139664#discussion_r717865346
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/roon-bridge/default.nix b/pkgs/servers/roon-bridge/default.nix
> @@ -15,20 +15,20 @@ stdenv.mkDerivation rec {
> [...]
> -    aarch64-linux = fetchurl {
> -      url = "https://web.archive.org/web/20210803071334/http://download.roonlabs.com/builds/RoonBridge_linuxarmv8.tar.bz2";
> -      sha256 = "sha256-zZj7PkLUYYHo3dngqErv1RqynSXi6/D5VPZWfrppX5U=";
> -    };
> -  }.${system} or throwSystem;
> +  src =
> +    let
> +      urlVersion = builtins.replaceStrings [ "." "-" ] [ "00" "00" ] version;

```suggestion
      urlVersion = builtins.replaceStrings [ "." "-" ] version;
```
