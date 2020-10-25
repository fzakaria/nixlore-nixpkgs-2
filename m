From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimv: init at unstable-2019-10-31
Date: Sun, 25 Oct 2020 15:29:49 +0000
Message-ID: <101548.rc511611632@nixpkgs.nixlore.dev>
In-Reply-To: <101548.patch.ea0d88824249@nixpkgs.nixlore.dev>
References: <101548@nixpkgs.nixlore.dev> <101548.patch.ea0d88824249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101548#discussion_r511611632
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vimv/default.nix b/pkgs/tools/misc/vimv/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    repo = "vimv";
> +    rev = "4152496c1946f68a13c648fb7e583ef23dac4eb8";
> +    sha256 = "1fsrfx2gs6bqx7wk7pgcji2i2x4alqpsi66aif4kqvnpqfhcfzjd";
> +  };
> +  phases = [ "installPhase" ];
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    sed 's:#!/bin/bash:#!${bash}/bin/bash:' $src/vimv > $out/bin/vimv

does `patchShebangs $out/bin/vimv` work?
