From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tunnelx: init at 2023-07-nix
Date: Thu, 29 Jun 2023 11:49:23 +0000
Message-ID: <239739.rc1246512765@nixpkgs.nixlore.dev>
In-Reply-To: <239739.patch.35ec55c81382@nixpkgs.nixlore.dev>
References: <239739@nixpkgs.nixlore.dev> <239739.patch.35ec55c81382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239739#discussion_r1246512765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/tunnelx/default.nix b/pkgs/applications/gis/tunnelx/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +    mkdir -p $out/java
> +    cp -r Tunnel $out/java
> +    cp -r symbols $out/java
> +    cp -r tutorials $out/java
> +    makeWrapper ${jre}/bin/java $out/bin/tunnelx \
> +        --add-flags "-cp $out/java Tunnel.MainBox" \
> +        --set SURVEX_EXECUTABLE_DIR ${survex}/bin/ \
> +        --set TUNNEL_USER_DIR $out/java/

```suggestion
      --add-flags "-cp $out/java Tunnel.MainBox" \
      --set SURVEX_EXECUTABLE_DIR ${survex}/bin/ \
      --set TUNNEL_USER_DIR $out/java/
```
