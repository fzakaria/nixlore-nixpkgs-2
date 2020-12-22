From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: Big Sur-compatible stdenv bootstrap
Date: Tue, 22 Dec 2020 08:21:45 +0000
Message-ID: <107013.rc547133954@nixpkgs.nixlore.dev>
In-Reply-To: <107013.rc544189157@nixpkgs.nixlore.dev>
References: <107013@nixpkgs.nixlore.dev> <107013.rc544189157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107013#discussion_r547133954
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -167,19 +167,50 @@ in rec {
> [...]
> +            cp -r ${self.darwin.darwin-stubs}/usr/lib $out/lib
> +            chmod -R +w $out/lib
> +            substituteInPlace $out/lib/libSystem.B.tbd --replace /usr/lib/system $out/lib/system
> +
> +            ln -s libSystem.B.tbd $out/lib/libSystem.tbd
> +
> +            for name in c dbm dl info m mx poll proc pthread rpcsvc util gcc_s.10.4 gcc_s.10.5; do
> +              ln -s libSystem.tbd $out/lib/lib$name.tbd

The current implementation of stub generation collects the contents of system libraries, but not their aliases. This same structure is also present in the [main definition of libSystem](https://github.com/nixos/nixpkgs/blob/9d92c9d0a797b19662968b250919d075317d7379/pkgs/os-specific/darwin/apple-source-releases/Libsystem/default.nix#L100-L103).
