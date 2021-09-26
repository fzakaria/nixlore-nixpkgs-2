From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hledger-check-fancyassertions: init at 1.23
Date: Sun, 26 Sep 2021 14:07:35 +0000
Message-ID: <139534.rc716209616@nixpkgs.nixlore.dev>
In-Reply-To: <139534.patch.0ec6fc72a0cc@nixpkgs.nixlore.dev>
References: <139534@nixpkgs.nixlore.dev> <139534.patch.0ec6fc72a0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139534#discussion_r716209616
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/hledger-check-fancyassertions/default.nix b/pkgs/applications/office/hledger-check-fancyassertions/default.nix
> @@ -0,0 +1,40 @@
> +{lib, stdenv, haskellPackages, fetchurl, writers, ghc}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "hledger-check-fancyassertions";
> +  version = haskellPackages.hledger-lib.version;
> +
> +  src = fetchurl {
> +    url = "https://raw.githubusercontent.com/simonmichael/hledger/hledger-lib-${version}/bin/hledger-check-fancyassertions.hs";

I don't think this is a good idea. I would prefer a stable url, which contains the commit id. Because of the fixed hash, this solution will break with the next hledger release but we won't notice because hydra will still have the output with this hash.
