From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: Big Sur-compatible stdenv bootstrap
Date: Wed, 16 Dec 2020 10:35:52 +0000
Message-ID: <107013.rc544189157@nixpkgs.nixlore.dev>
In-Reply-To: <107013.patch.34c8fae43997@nixpkgs.nixlore.dev>
References: <107013@nixpkgs.nixlore.dev> <107013.patch.34c8fae43997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107013#discussion_r544189157
X-GitHub-Login: LnL7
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

Hmm, why do we need this? I would expect all of these to be part of the stubs.
