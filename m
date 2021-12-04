From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] sgx-sdk: improve derivation
Date: Sat, 04 Dec 2021 12:59:42 +0000
Message-ID: <146058.rc762424327@nixpkgs.nixlore.dev>
In-Reply-To: <146058.patch.6c2369d20f72@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev> <146058.patch.6c2369d20f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058#discussion_r762424327
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
> @@ -209,25 +209,53 @@ stdenv.mkDerivation rec {
> [...]
> +    source $out/share/bin/environment
> +
> +    TESTDIR=`mktemp -d`
> +    cp -r $out/share/SampleCode $TESTDIR/
> +
> +    for dir in "Cxx11SGXDemo" "SampleEnclave" "SampleEnclavePCL" "SealUnseal" "Switchless"; do
> +      cd $TESTDIR/SampleCode/$dir/
> +      make SGX_MODE=SIM

Does this run on amd cpus or on intel CPUs without SGX as well?
