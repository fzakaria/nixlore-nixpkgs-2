From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: Big Sur-compatible stdenv bootstrap
Date: Thu, 24 Dec 2020 04:35:54 +0000
Message-ID: <107013.rc548378325@nixpkgs.nixlore.dev>
In-Reply-To: <107013.rc544189157@nixpkgs.nixlore.dev>
References: <107013@nixpkgs.nixlore.dev> <107013.rc544189157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107013#discussion_r548378325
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

I tried implementing this but ran into a snag with libutil. Current `darwin.Libsystem` defines this as a symlink alias to `libSystem.tbd`, but in the source version of macOS, this is a distinct library. Now that the aliases are more precise, there is no "libutil" alias so `libuv` fails due to linking with `-lutil`. The easy solution is to add `libutil` to the list of stubbed libraries and include this in the definition of `darwin.Libsystem`, but I'm wondering if I should stub all the libraries instead.

See comparisons for
 - [stubbing libutil](https://github.com/NixOS/darwin-stubs/compare/main...thefloweringash:stub-libutil?expand=1)
 - [stubbing all libraries](https://github.com/NixOS/darwin-stubs/compare/main...thefloweringash:stub-all-libs?expand=1)
