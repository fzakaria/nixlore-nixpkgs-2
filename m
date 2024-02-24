From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-systemview: init at 352a
Date: Sat, 24 Feb 2024 04:58:34 +0000
Message-ID: <214195.rc1501345009@nixpkgs.nixlore.dev>
In-Reply-To: <214195.rc1484639807@nixpkgs.nixlore.dev>
References: <214195@nixpkgs.nixlore.dev> <214195.rc1484639807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214195#discussion_r1501345009
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/segger-systemview/package.nix b/pkgs/by-name/se/segger-systemview/package.nix
> @@ -0,0 +1,186 @@
> [...]
> +    mkdir -p $out/bin
> +    mv SystemView $out/bin
> +
> +    # This library is opened via dlopen at runtime
> +    for libr in ${segger-jlink}/lib/*; do
> +      ln -s $libr $out/bin
> +    done
> +    mv Description $out/bin

The `Description` files must be placed next to the binary and are read during runtime. They contain important configuration data, despite the name.

I moved the line up as suggested.
