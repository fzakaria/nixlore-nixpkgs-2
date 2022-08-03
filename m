From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Wed, 03 Aug 2022 21:31:05 +0000
Message-ID: <183099.rc937155310@nixpkgs.nixlore.dev>
In-Reply-To: <183099.patch.7a7f1ae4540e@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.patch.7a7f1ae4540e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r937155310
X-GitHub-Login: SuperSandro2000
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

That won't work on darwin.
