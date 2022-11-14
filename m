From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Mon, 14 Nov 2022 20:59:37 +0000
Message-ID: <201081.rc1022060313@nixpkgs.nixlore.dev>
In-Reply-To: <201081.rc1020974626@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev> <201081.rc1020974626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1022060313
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/asusctl/default.nix b/pkgs/applications/system/asusctl/default.nix
> @@ -0,0 +1,102 @@
> [...]
> +    install -Dm644 $src/rog-anime/data/anime/custom/sonic-run.gif $out/share/asusd/anime/custom/sonic-run.gif
> +    install -Dm644 $src/rog-anime/data/anime/custom/sonic-wait.gif $out/share/asusd/anime/custom/sonic-wait.gif
> +    install -Dm644 $src/rog-anime/data/anime/custom/rust.png $out/share/asusd/anime/custom/rust.png
> +    install -Dm644 $src/rog-anime/data/anime/custom/diagonal-template.png $out/share/asusd/anime/custom/diagonal-template.png
> +
> +    install -Dm644 $src/rog-anime/data/anime/asus/gaming/Controller.gif $out/share/asusd/anime/asus/gaming/Controller.gif
> +
> +    install -Dm644 $src/data/asusd.rules $out/lib/udev/rules/99-asusd.rules

Factorized using *.
The makefile is not usable because they install other things like the service and rules. I think it is better to do this in the nix file instead of patching the makefile.
