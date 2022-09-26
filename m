From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frawk: init at 0.4.6
Date: Mon, 26 Sep 2022 21:03:20 +0000
Message-ID: <192964.rc980501457@nixpkgs.nixlore.dev>
In-Reply-To: <192964.patch.fcf1534fc7ab@nixpkgs.nixlore.dev>
References: <192964@nixpkgs.nixlore.dev> <192964.patch.fcf1534fc7ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192964#discussion_r980501457
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/frawk/default.nix b/pkgs/tools/text/frawk/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  preBuild = lib.optionalString (elem "default" features || elem "llvm_backend" features) ''
> +    export LLVM_SYS_120_PREFIX=${llvmPackages_12.llvm.dev}
> +  '' + lib.optionalString (elem "default" features || elem "unstable" features) ''
> +    export RUSTC_BOOTSTRAP=1
> +  '';
> +
> +  # depends on cpu instructions that may not be available on builders
> +  doCheck = false;

Which ones? Can we use the ``stdenv.hostPlatform.avxSupport`` boolean or similar?
