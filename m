From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Fri, 26 Jun 2020 10:57:21 +0000
Message-ID: <91353.rc446114292@nixpkgs.nixlore.dev>
In-Reply-To: <91353.rc445551942@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev> <91353.rc445551942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#discussion_r446114292
X-GitHub-Login: Mic92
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

I will decouple this from the binary eventually and move it to an environment variable so that generating a new manpage does not trigger a rebuild of this executable.
