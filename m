From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Thu, 25 Jun 2020 13:20:13 +0000
Message-ID: <91353.rc445551942@nixpkgs.nixlore.dev>
In-Reply-To: <91353.patch.27ac73de6ea1@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev> <91353.patch.27ac73de6ea1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#discussion_r445551942
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config/default.nix b/nixos/modules/installer/tools/nixos-generate-config/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    install -D -m755 ./target/release/nixos-generate-config \
> +       $out/bin/nixos-generate-config
> +  '';
> +
> +  NIXOS_MANPAGES = "${nixos-manpages}/share/man";

IMHO this derivation shouldn't install manpages at all, it creates a collision if both `config.system.build.manual.manpages` and `config.system.build.nixos-generate-config` install the same manpage.
