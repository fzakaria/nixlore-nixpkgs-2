From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-tss: fix CVE-2023-22745
Date: Fri, 30 Jun 2023 15:54:46 +0000
Message-ID: <240750.rc1248025577@nixpkgs.nixlore.dev>
In-Reply-To: <240750.rc1248019414@nixpkgs.nixlore.dev>
References: <240750@nixpkgs.nixlore.dev> <240750.rc1248019414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240750#discussion_r1248025577
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tpm2-tss/default.nix b/pkgs/development/libraries/tpm2-tss/default.nix
> @@ -53,6 +53,9 @@ stdenv.mkDerivation rec {
>      # Do not rely on dynamic loader path
>      # TCTI loader relies on dlopen(), this patch prefixes all calls with the output directory
>      ./no-dynamic-loader-path.patch
> +    # Backport of https://github.com/tpm2-software/tpm2-tss/commit/306490c8d848c367faa2d9df81f5e69dab46ffb5
> +    # Does not apply cleanly because of tests
> +    ./CVE-2023-22745.patch

that way you know the tests are going to run!
(fixed, sorry about that)
