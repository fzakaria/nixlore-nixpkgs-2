From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvscode-server: 1.62.3 -> 1.66.0
Date: Mon, 04 Apr 2022 19:19:23 +0000
Message-ID: <167166.rc842064783@nixpkgs.nixlore.dev>
In-Reply-To: <167166.rc842059180@nixpkgs.nixlore.dev>
References: <167166@nixpkgs.nixlore.dev> <167166.rc842059180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167166#discussion_r842064783
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/openvscode-server/default.nix b/pkgs/servers/openvscode-server/default.nix
> @@ -150,13 +151,9 @@ in stdenv.mkDerivation rec {
> [...]
> -    cp -R -T ../vscode-reh-web-${vsBuildTarget} "$out/libexec"
> -
> -    ln -s ${nodejs}/bin/node $out/libexec
> -
> -    makeWrapper "$out/libexec/server.sh" "$out/bin/openvscode-server"
> +    mkdir -p $out
> +    cp -R -T ../vscode-reh-web-${vsBuildTarget} $out
> +    ln -s ${nodejs}/bin/node $out

This is to match the folder structure that the upstream project ships in their releases. Hopefully it shouldn't be a breaking change as it still retains `bin/openvscode-server` as the entrypoint.
