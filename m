From: "aaronjanse" <aaronjanse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Redox OS as a target
Date: Tue, 21 Jul 2020 02:45:05 +0000
Message-ID: <93568.rc457803301@nixpkgs.nixlore.dev>
In-Reply-To: <93568.rc457801790@nixpkgs.nixlore.dev>
References: <93568@nixpkgs.nixlore.dev> <93568.rc457801790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93568#discussion_r457803301
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/relibc/default.nix b/pkgs/development/libraries/relibc/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenvNoCC, buildPackages, fetchurl }:
> +
> +stdenvNoCC.mkDerivation {
> +  name = "binary-relibc-latest";
> +
> +  # snapshot of https://static.redox-os.org/toolchain/x86_64-unknown-redox/relibc-install.tar.gz
> +  src = fetchTarball {

As far as I know, fetchipfs requires a locally running ipfs daemon (not spawned by Nix), which I'd like to avoid
