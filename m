From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Thu, 04 Aug 2022 08:49:40 +0000
Message-ID: <183099.rc937521203@nixpkgs.nixlore.dev>
In-Reply-To: <183099.rc937155310@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.rc937155310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r937521203
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cmsis-pack-manager/default.nix b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +  preBuild = ''
> +    mkdir -p rust/target/release/deps
> +    ln -s ${native}/lib/libcmsis_cffi.* rust/target/release/deps/
> +  '';
> +
> +  preCheck = ''
> +    # Otherwise the test uses a dummy library (missing all symbols)
> +    ln -sf ../build/lib/cmsis_pack_manager/_native__lib.so cmsis_pack_manager/_native__lib.so

I replaced `.so` with `${stdenv.hostPlatform.extensions.sharedLibrary}`, though I can’t test it on Darwin.
