From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-snap: init at 1.7.3
Date: Sun, 28 Nov 2021 04:58:58 +0000
Message-ID: <144177.rc757843437@nixpkgs.nixlore.dev>
In-Reply-To: <144177.rc748700269@nixpkgs.nixlore.dev>
References: <144177@nixpkgs.nixlore.dev> <144177.rc748700269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144177#discussion_r757843437
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/btrfs-snap/default.nix b/pkgs/tools/filesystems/btrfs-snap/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  buildInputs = [ bash btrfs-progs ];
> +  nativeBuildInputs = [ makeWrapper ];
> +  dontConfigure = true;
> +  dontBuild = true;
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp * $out/bin/
> +    wrapProgram $out/bin/btrfs-snap --prefix PATH : ${lib.makeBinPath [ btrfs-progs ]}

Ouch. The script worked as-is on my NixOS machine. Surprised those deps got pulled in without me declaring them. Fixed.
