From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tunnelx: minor refactor and cleanup
Date: Fri, 14 Jul 2023 19:58:22 +0000
Message-ID: <243521.rc1264101646@nixpkgs.nixlore.dev>
In-Reply-To: <243521.rc1264000566@nixpkgs.nixlore.dev>
References: <243521@nixpkgs.nixlore.dev> <243521.rc1264000566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243521#discussion_r1264101646
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/tunnelx/default.nix b/pkgs/applications/gis/tunnelx/default.nix
> @@ -19,34 +19,35 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    runHook preInstall
> +
>      mkdir -p $out/bin $out/java
>      cp -r symbols Tunnel tutorials $out/java
>      makeWrapper ${jre}/bin/java $out/bin/tunnelx \
>        --add-flags "-cp $out/java Tunnel.MainBox" \
> -      --set SURVEX_EXECUTABLE_DIR ${survex}/bin/ \
> +      --set SURVEX_EXECUTABLE_DIR ${lib.getBin survex} \

Fixed
