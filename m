From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile_3_0: 3.0.7 -> 3.0.8
Date: Wed, 16 Mar 2022 10:15:28 +0000
Message-ID: <160051.rc827838863@nixpkgs.nixlore.dev>
In-Reply-To: <160051.patch.4e9cfefb8a49@nixpkgs.nixlore.dev>
References: <160051@nixpkgs.nixlore.dev> <160051.patch.4e9cfefb8a49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160051#discussion_r827838863
X-GitHub-Login: bobby285271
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

We have `guile = guile_2_2;` in all-packages.nix, will it be possible that this will bump guile_2_2 instead? See sample run in #164197. Sorry I am really not expert of updateScript.
