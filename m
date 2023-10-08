From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] MPI related packages: use multiple outputs
Date: Sun, 08 Oct 2023 17:08:50 +0000
Message-ID: <259736.rc1349747781@nixpkgs.nixlore.dev>
In-Reply-To: <259736.patch.a56afaa19e39@nixpkgs.nixlore.dev>
References: <259736@nixpkgs.nixlore.dev> <259736.patch.a56afaa19e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259736#discussion_r1349747781
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openmpi/default.nix b/pkgs/development/libraries/openmpi/default.nix
> @@ -66,13 +68,13 @@ in stdenv.mkDerivation rec {
> [...]
> +    ++ lib.optionals fabricSupport [ "--with-psm2=${lib.getDev libpsm2}" "--with-libfabric=${lib.getDev libfabric}" ]
>      ;
>  
>    enableParallelBuilding = true;
>  
>    postInstall = ''
> -    rm -f $out/lib/*.la
> +    find $out/lib/ -name "*.la" -exec rm -f \{} \;

Unrelated change. Please put it in a separate commit and explain the what/why of that change.

(I checked and found that there is only one *.la file in the output: `result/lib/openmpi/libompi_dbg_msgq.la`. So that means the current code is a NOP. I'm not sure why we're removing *.la files though.)
