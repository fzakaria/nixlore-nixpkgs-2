From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: Add auto-updater script
Date: Wed, 21 Sep 2022 15:53:03 +0000
Message-ID: <192265.rc976689891@nixpkgs.nixlore.dev>
In-Reply-To: <192265.patch.0a08b8a83e5c@nixpkgs.nixlore.dev>
References: <192265@nixpkgs.nixlore.dev> <192265.patch.0a08b8a83e5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192265#discussion_r976689891
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/bun/default.nix b/pkgs/development/web/bun/default.nix
> @@ -64,4 +64,20 @@ stdenvNoCC.mkDerivation rec {
> [...]
> +      FORMATTED_OLD="bun-v${version}"
> +      if [[ "${FORMATTED_OLD}" = "$NEW_VERSION" ]]; then
> +          echo "The new version same as the old version."
> +          exit 0
> +      fi
> +      USABLE_NEW_VERSION = printf '%s\n' "${NEW_VERSION//bun-v/}"
> +      for platform in ${lib.escapeShellArgs meta.platforms}; do
> +        update-source-version "bun" "0" "${lib.fakeSha256}" --source-key="sources.$platform"

You need to have `sources` attribute containing the per-platform sources for this to work. You can add it to `passthru` too.
