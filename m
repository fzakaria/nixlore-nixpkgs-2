From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tunnelx: init at 2023-07-nix
Date: Fri, 14 Jul 2023 17:41:51 +0000
Message-ID: <239739.rc1263984209@nixpkgs.nixlore.dev>
In-Reply-To: <239739.patch.35ec55c81382@nixpkgs.nixlore.dev>
References: <239739@nixpkgs.nixlore.dev> <239739.patch.35ec55c81382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239739#discussion_r1263984209
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/tunnelx/default.nix b/pkgs/applications/gis/tunnelx/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin $out/java
> +    cp -r symbols Tunnel tutorials $out/java
> +    makeWrapper ${jre}/bin/java $out/bin/tunnelx \
> +      --add-flags "-cp $out/java Tunnel.MainBox" \
> +      --set SURVEX_EXECUTABLE_DIR ${survex}/bin/ \

`${lib.getBin survex}`
