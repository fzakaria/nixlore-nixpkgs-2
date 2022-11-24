From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] asusctl, supergfxctl: init, add nixos modules
Date: Thu, 24 Nov 2022 20:38:33 +0000
Message-ID: <201081.rc1031813372@nixpkgs.nixlore.dev>
In-Reply-To: <201081.rc1031812202@nixpkgs.nixlore.dev>
References: <201081@nixpkgs.nixlore.dev> <201081.rc1031812202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201081#discussion_r1031813372
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/asusctl/default.nix b/pkgs/applications/system/asusctl/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +    install -Dm644 $src/data/asusd-ledmodes.toml $out/share/asusd/data/asusd-ledmodes.toml
> +
> +    install -Dm644 $src/data/asusd.rules $out/lib/udev/rules.d/99-asusd.rules
> +    sed -i -e s,systemctl,${systemd}/bin/systemctl, $out/lib/udev/rules.d/99-asusd.rules
> +  '';
> +
> +  postFixup = ''
> +    patchelf --set-rpath  "$(patchelf --print-rpath $out/bin/rog-control-center):${lib.makeLibraryPath buildInputs}" $out/bin/rog-control-center

Unfortunately not, if the patch is not made the control center does not work.
