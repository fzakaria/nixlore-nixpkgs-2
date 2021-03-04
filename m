From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: 23.1.4 -> 23.2.6, 22.3 -> 22.3.4.16, 21.3.8.3 -> 21.3.8.21
Date: Thu, 04 Mar 2021 00:57:39 +0000
Message-ID: <114589.rc586928783@nixpkgs.nixlore.dev>
In-Reply-To: <114589.patch.81aa7a13441b@nixpkgs.nixlore.dev>
References: <114589@nixpkgs.nixlore.dev> <114589.patch.81aa7a13441b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114589#discussion_r586928783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -57,17 +57,14 @@ in stdenv.mkDerivation ({
> [...]
>    # On some machines, parallel build reliably crashes on `GEN    asn1ct_eval_ext.erl` step
>    enableParallelBuilding = parallelBuild;
>  
> -  # Clang 4 (rightfully) thinks signed comparisons of pointers with NULL are nonsense
>    prePatch = ''
> -    substituteInPlace lib/wx/c_src/wxe_impl.cpp --replace 'temp > NULL' 'temp != NULL'
> -
>      ${prePatch}

Can we replace this with inherit prePatch?
