From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roam-research: add aarch64-darwin and x86_64-darwin support
Date: Sat, 30 Sep 2023 19:08:40 +0000
Message-ID: <258236.rc1341999141@nixpkgs.nixlore.dev>
In-Reply-To: <258236.rc1341998936@nixpkgs.nixlore.dev>
References: <258236@nixpkgs.nixlore.dev> <258236.rc1341998936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258236#discussion_r1341999141
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/roam-research/darwin.nix b/pkgs/applications/office/roam-research/darwin.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  sourceRoot = "${appName}.app";
> +
> +  buildInputs = [ undmg ];
> +  installPhase = ''
> +    mkdir -p "$out/Applications/${appName}.app"
> +    cp -R . "$out/Applications/${appName}.app"
> +  '';

adding the binary to `$out/bin` allows for `nix run` to work on darwin
