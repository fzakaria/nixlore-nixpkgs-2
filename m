From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile_3_0: 3.0.7 -> 3.0.8
Date: Wed, 16 Mar 2022 23:13:41 +0000
Message-ID: <160051.rc828523848@nixpkgs.nixlore.dev>
In-Reply-To: <160051.rc827838863@nixpkgs.nixlore.dev>
References: <160051@nixpkgs.nixlore.dev> <160051.rc827838863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160051#discussion_r828523848
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
> @@ -126,6 +130,20 @@ builder rec {
> [...]
> +      #!nix-shell -i bash -p curl pcre common-updater-scripts
> +
> +      set -eu -o pipefail
> +
> +      # Expect the text in format of '"https://ftp.gnu.org/gnu/guile/guile-3.0.8.tar.gz"'
> +      new_version="$(curl -s https://www.gnu.org/software/guile/download/ |
> +          pcregrep -o1 '"https://ftp.gnu.org/gnu/guile/guile-(3[.0-9]+).tar.gz"')"
> +      update-source-version ${pname} "$new_version"

Oh, that's unexpected. The file location looks off. Looking.
