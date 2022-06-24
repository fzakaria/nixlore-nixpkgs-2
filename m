From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pixelorama: init at 0.10.1
Date: Fri, 24 Jun 2022 22:29:31 +0000
Message-ID: <178898.rc906443211@nixpkgs.nixlore.dev>
In-Reply-To: <178898.patch.53c202dc53b8@nixpkgs.nixlore.dev>
References: <178898@nixpkgs.nixlore.dev> <178898.patch.53c202dc53b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178898#discussion_r906443211
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pixelorama/default.nix b/pkgs/applications/editors/pixelorama/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    export HOME="$(pwd)"
> +    mkdir -p .local/share/godot/
> +    ln -s "${godot-export-templates}/share/godot/templates" ".local/share/godot/templates"
> +    mkdir -p build
> +    godot-headless -v --export "Linux/X11 64-bit" ./build/pixelorama

Can it also be built on other platforms? Maybe you can make it dynamic with `stdenv.hostPlatform.linuxArch`

If not meta.platform should be “x86_64-linux” only
