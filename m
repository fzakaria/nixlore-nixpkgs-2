From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin: Big Sur-compatible stdenv bootstrap
Date: Wed, 23 Dec 2020 08:39:04 +0000
Message-ID: <107013.rc547810239@nixpkgs.nixlore.dev>
In-Reply-To: <107013.rc544189157@nixpkgs.nixlore.dev>
References: <107013@nixpkgs.nixlore.dev> <107013.rc544189157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107013#discussion_r547810239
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

I've opened a PR to include the symlinks in the stubs repo: https://github.com/NixOS/darwin-stubs/pull/5. The stubs repo is a stub of (a slice of) an entire system, so there's still some work required to figure out which symlinks belong to libSystem and which are unrelated. I'm imagining something like
```sh
while read -r alias; do
  target=$(readlink "$alias")
  if [ "$target" == "libSystem.tbd" ] || [ "$target" == "libSystem.B.tbd" ]; then
    cp -d "$alias" "$out/usr/lib"
  fi
done < <(echo ${darwin-stubs}/usr/lib/*.tbd)
```
