From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice: 11.1.0.9615 -> 11.1.0.11664
Date: Fri, 24 Jun 2022 11:20:05 +0000
Message-ID: <178289.rc905969143@nixpkgs.nixlore.dev>
In-Reply-To: <178289.patch.6fc3f6e38145@nixpkgs.nixlore.dev>
References: <178289@nixpkgs.nixlore.dev> <178289.patch.6fc3f6e38145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178289#discussion_r905969143
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/wpsoffice/default.nix b/pkgs/applications/office/wpsoffice/default.nix
> @@ -129,44 +116,46 @@ stdenv.mkDerivation rec {
> [...]
> -    for i in wps wpp et wpspdf; do
> -      mv $out/bin/$i $out/bin/.$i-orig
> -      makeWrapper ${steam-run}/bin/steam-run $out/bin/$i \
> -        --add-flags $out/bin/.$i-orig \
> -        --argv0 $i
> -    done
> -  '';
> +  installPhase =

It will still be nice to add `runHook preInstall` and `runHook postInstall` before  #175605 is resolved
