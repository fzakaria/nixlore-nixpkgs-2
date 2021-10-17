From: "shazow" <shazow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_flatpak:_1.10.2_=E2=86=92_1.12.2?=
Date: Sun, 17 Oct 2021 19:17:57 +0000
Message-ID: <141913.rc730462933@nixpkgs.nixlore.dev>
In-Reply-To: <141913.patch.3c3fc76c1353@nixpkgs.nixlore.dev>
References: <141913@nixpkgs.nixlore.dev> <141913.patch.3c3fc76c1353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141913#discussion_r730462933
X-GitHub-Login: shazow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatpak/default.nix b/pkgs/development/libraries/flatpak/default.nix
> @@ -90,25 +91,19 @@ stdenv.mkDerivation rec {
> [...]
>      ./validate-icon-pixbuf.patch
> +
> +    # Tests don't respect the FLATPAK_BINARY override that was added, this is a workaround.
> +    # https://github.com/flatpak/flatpak/pull/4496 (Can be removed once included).
> +    (fetchpatch {
> +      url = "https://github.com/flatpak/flatpak/commit/96dbe28cfa96e80b23fa1d8072eb36edad41279c.patch";
> +      sha256 = "1jczk06ymfs98h3nsg245g0jwxvml7wg2x6pb7mrfpsdmrpz2czd";
> +    })

Added `fetchpatch` for the tests fix PR.
