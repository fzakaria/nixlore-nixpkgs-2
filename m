From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lldap: frontend: replace vendor download with wasm build from source
Date: Mon, 15 May 2023 13:57:55 +0000
Message-ID: <231272.rc1193884083@nixpkgs.nixlore.dev>
In-Reply-To: <231272.rc1193841187@nixpkgs.nixlore.dev>
References: <231272@nixpkgs.nixlore.dev> <231272.rc1193841187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231272#discussion_r1193884083
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/ldap/lldap/default.nix b/pkgs/servers/ldap/lldap/default.nix
> @@ -1,68 +1,115 @@
> [...]
> +    pname = commonDerivationAttrs.pname + "-frontend";
> +
> +    nativeBuildInputs = [
> +      wasm-pack-git wasm-bindgen-cli binaryen which rustc-wasm rustc-wasm.llvmPackages.lld
> +    ];
> +
> +    buildPhase = ''
> +      HOME=`pwd` RUSTFLAGS="-C linker=lld" ./app/build.sh

@bendlas's comment showed up delayed for me :(

I guess we can set change `HOME=$(pwd)` to `HOME=$TMPDIR` in the next version bump.
The next update will be quite involved anyway :)
