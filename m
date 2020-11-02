From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blackmagic decklink: init pkg and module at 12.2
Date: Mon, 02 Nov 2020 18:49:04 +0000
Message-ID: <102512.rc516185224@nixpkgs.nixlore.dev>
In-Reply-To: <102512.patch.aa691f07224b@nixpkgs.nixlore.dev>
References: <102512@nixpkgs.nixlore.dev> <102512.patch.aa691f07224b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102512#discussion_r516185224
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/decklink/default.nix b/pkgs/os-specific/linux/decklink/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    make -C $sourceRoot/blackmagic-io-11.6a26 -j$NIX_BUILD_CORES
> +
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    make -C $KERNELDIR M=$sourceRoot/blackmagic-11.6a26 modules_install
> +    make -C $KERNELDIR M=$sourceRoot/blackmagic-io-11.6a26 modules_install

runHook postInstall
