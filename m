From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blackfire: 2.5.2 -> 2.8.0
Date: Thu, 21 Apr 2022 22:27:09 +0000
Message-ID: <169618.rc855637118@nixpkgs.nixlore.dev>
In-Reply-To: <169618.patch.2cbdaf9fbeef@nixpkgs.nixlore.dev>
References: <169618@nixpkgs.nixlore.dev> <169618.patch.2cbdaf9fbeef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169618#discussion_r855637118
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/blackfire/default.nix b/pkgs/development/tools/misc/blackfire/default.nix
> @@ -2,64 +2,104 @@
> [...]
> +
> +      if [[ "${version}" = "$NEW_VERSION" ]]; then
> +          echo "The new version same as the old version."
> +          exit 0
> +      fi
> +
> +      for platform in ${lib.concatStringsSep " " meta.platforms}; do
> +        update-source-version "blackfire" "0" "${lib.fakeSha256}" "--system=$platform"

Hmm, turns out the `--system` flag will not actually work when you do not have access to builder for such system. But that will need to be fixed in `common-updater-scripts`.
