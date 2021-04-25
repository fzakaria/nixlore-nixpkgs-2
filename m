From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 5.2.1 -> 6.1.2
Date: Sun, 25 Apr 2021 10:03:08 +0000
Message-ID: <120224.rc619788220@nixpkgs.nixlore.dev>
In-Reply-To: <120224.patch.8e2d3f941e28@nixpkgs.nixlore.dev>
References: <120224@nixpkgs.nixlore.dev> <120224.patch.8e2d3f941e28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120224#discussion_r619788220
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -1,35 +1,34 @@
> [...]
>  
>    # This repo has a private submodule "e" which fetchgit cannot handle without failing.
>    src = fetchFromGitHub {
>      owner = "gravitational";
>      repo = "teleport";
>      rev = "v${version}";
> -    sha256 = "sha256-8WEVH+04y1/s9KpBlK/LrgHG7qTpu2LqtanKKdi9N08=";
> +    sha256 = "sha256-LoFTsab+vDHe+uaCxikS0EsU0PGrw/4C9em3uACwJvY=";

I got a hash mismatch:

```
unpacking source archive /build/v6.1.2.tar.gz
hash mismatch in fixed-output derivation '/nix/store/4jp2cawmlmfizpsx1v7gf0kmn97prh0z-source':
  wanted: sha256:1xi6n00bidz9yl1gxhxby7818jyh28lwd0p6zbg33g7ylsqm709f
  got:    sha256:01bhi1bwi5prj0x2cvc7m46avyig9w6hy7xk868v26p06inrx5p1
```

```
[lukegb@totoro:~/Projects/nixpkgs/pr120224]$ nix to-sri sha256:1xi6n00bidz9yl1gxhxby7818jyh28lwd0p6zbg33g7ylsqm709f
sha256-LoFTsab+vDHe+uaCxikS0EsU0PGrw/4C9em3uACwJvY=

[lukegb@totoro:~/Projects/nixpkgs/pr120224]$ nix to-sri sha256:01bhi1bwi5prj0x2cvc7m46avyig9w6hy7xk868v26p06inrx5p1
sha256-4ZaebTTgGrGRQbMfDw1PL/qtDKmHbSY6kPmWyFeIcAU=
```
