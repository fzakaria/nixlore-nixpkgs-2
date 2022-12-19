From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Mon, 19 Dec 2022 22:25:16 +0000
Message-ID: <192285.rc1052688865@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.faa2d4fd4005@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.faa2d4fd4005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r1052688865
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/emoji/blobs_gg.nix b/pkgs/servers/akkoma/emoji/blobs_gg.nix
> @@ -0,0 +1,29 @@
> +{ lib, stdenv, fetchurl, unzip }:
> +
> +stdenv.mkDerivation rec {

This could be `stdenvNoCC`, or, in fact, the whole thing could just be `fetchzip`:

```nix
{ fetchzip, lib }:
let
  rev = "e764ba00b9c34524e3ff3ffd19a44fa2a5c296a5";
in fetchzip {
  pname = "blobs.gg";
  version = "unstable-2019-07-24";

  url = "https://git.pleroma.social/pleroma/emoji-index/-/raw/${rev}/packs/blobs_gg.zip";
  hash = "sha256-dnOwW93xTyJKRnYgvPgsqZHNWod4y80aNhBSVKNk6do=";

  stripRoot = false;

  meta = with lib; {
    description = "Blob emoji from blobs.gg repacked as APNG";
    homepage = "https://blobs.gg";
    license = licenses.asl20;
    maintainers = with maintainers; [ mvs ];
  };
}
```
