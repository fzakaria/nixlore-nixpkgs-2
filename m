From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: Fix publishing graph
Date: Tue, 10 Jan 2023 12:20:29 +0000
Message-ID: <205057.rc1065718935@nixpkgs.nixlore.dev>
In-Reply-To: <205057.patch.7db6808335f5@nixpkgs.nixlore.dev>
References: <205057@nixpkgs.nixlore.dev> <205057.patch.7db6808335f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205057#discussion_r1065718935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -18,35 +17,26 @@ stdenv.mkDerivation rec {
> [...]
> -    # remove the `git` in `dugite` because we want the `git` in `nixpkgs`
> -    chmod +w -R $out/share/${pname}/resources/app/node_modules/dugite/git
> -    chmod +w $out/share/${pname}/resources/app/node_modules/dugite
> -    rm -rf $out/share/${pname}/resources/app/node_modules/dugite/git
> -    chmod -w $out/share/${pname}/resources/app/node_modules/dugite
> +    echo '#!/usr/bin/env bash' > $out/bin/logseq
> +    echo '${appimage-run}/bin/appimage-run ${src}' >> $out/bin/logseq
> +    chmod +x $out/bin/logseq

Please keep using makeWrapper
