From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tuptime: 4.1.0 -> 5.0.0
Date: Fri, 19 Jun 2020 22:27:19 +0000
Message-ID: <89235.rc443065393@nixpkgs.nixlore.dev>
In-Reply-To: <89235.rc443060856@nixpkgs.nixlore.dev>
References: <89235@nixpkgs.nixlore.dev> <89235.rc443060856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89235#discussion_r443065393
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/tuptime/default.nix b/pkgs/tools/system/tuptime/default.nix
> @@ -20,9 +20,14 @@ stdenv.mkDerivation rec {
> [...]
> +    install -Dm 0755 $src/misc/scripts/db-tuptime-migrate-4.0-to-5.0.sh $out/share/tuptime/db-tuptime-migrate-4.0-to-5.0.sh
> +
> +    # no _tuptime group is created by the nixos module, only change the user
> +    substituteInPlace $out/share/tuptime/db-tuptime-migrate-4.0-to-5.0.sh \
> +      --replace "chown \"\''${USER_DB}\":\"\''${USER_DB}\" \"\''${SOURCE_DB}\" || exit 7" \
> +        "chown \"\''${USER_DB}\" \"\''${SOURCE_DB}\" || exit 7" \
> +      --replace "sqlite3" "${sqlite}/bin/sqlite3"
> +      # set sqlite3 (including in a comment) to avoid using a wrapper

the migrate script calls `sqlite3`, i prefer not using a wrapper to set `PATH` for this one item
