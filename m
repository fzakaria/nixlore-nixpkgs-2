From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacman: 5.2.2 -> 6.0.1
Date: Sat, 03 Sep 2022 19:03:44 +0000
Message-ID: <188038.rc962192117@nixpkgs.nixlore.dev>
In-Reply-To: <188038.patch.550c5b194773@nixpkgs.nixlore.dev>
References: <188038@nixpkgs.nixlore.dev> <188038.patch.550c5b194773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188038#discussion_r962192117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/pacman/default.nix b/pkgs/tools/package-management/pacman/default.nix
> @@ -1,41 +1,102 @@
> [...]
> +      --replace "/bin/true" "${coreutils}/bin/true"
> +    substituteInPlace scripts/repo-add.sh.in \
> +      --replace bsdtar "${libarchive}/bin/bsdtar"
> +    substituteInPlace scripts/pacman-key.sh.in \
> +      --replace "local KEYRING_IMPORT_DIR='@keyringdir@'" "" \
> +      --subst-var-by keyringdir '\$KEYRING_IMPORT_DIR' \
> +      --replace "--batch --check-trustdb" "--batch --check-trustdb --allow-weak-key-signatures"
> +  ''; # the line above should be removed once Arch migrates to gnupg 2.3.x

Does this mean line 78 only?
