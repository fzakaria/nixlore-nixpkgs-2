From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nufmt: init at 0.1.0
Date: Mon, 25 Sep 2023 18:46:05 +0000
Message-ID: <257297.rc1336267895@nixpkgs.nixlore.dev>
In-Reply-To: <257297.patch.da5f685b7b2b@nixpkgs.nixlore.dev>
References: <257297@nixpkgs.nixlore.dev> <257297.patch.da5f685b7b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257297#discussion_r1336267895
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nufmt/default.nix b/pkgs/development/tools/nufmt/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "nushell";
> +    repo = "nufmt";
> +    rev = "796ee834c1e31ead4c5479bf2827a4339c5d61d1";
> +    hash = "sha256-BwKLl8eMCrqVt9PA5SHAXxu3ypP2ePcSuljKL+wSkvw=";
> +  };
> +
> +  cargoSha256 = "sha256-JL1Ot2ldvieRM/SNLCC2YZ5b2hD98GXp+H4T/OFuKfk=";

I got a different checksum here:

```
┏━ 2 Errors:
┃ error: builder for '/nix/store/v0jx1sgv5v0c6axjpcq87xmpgvalgspx-nufmt-0.1.0-vendor.tar.gz.drv' failed with exit code 1
┃ error: build of '/nix/store/v0jx1sgv5v0c6axjpcq87xmpgvalgspx-nufmt-0.1.0-vendor.tar.gz.drv' on 'ssh-ng://nix@ryan.dse.in.tum.de' failed: hash mismatch in fixed-output derivation '/nix/store/v0jx1sgv5v0c6axjpcq87xmpgvalgspx-nufmt-0.1.0-vendor.tar.gz.drv':
┃          specified: sha256-JL1Ot2ldvieRM/SNLCC2YZ5b2hD98GXp+H4T/OFuKfk=
┃             got:    sha256-SsOnuDnWkSRA5l8D04GqSwrAlijgWZNA8VdrZvB86SQ=
┣━ Dependency Graph:
┃       ┌─ ✔︎ source ⏱︎ 1s
┃    ┌─ ⚠︎ nufmt-0.1.0-vendor.tar.gz failed with exit code 1 after ⏱︎ 17s in fixupPhase
┃ ┌─ ⏳︎ nufmt-0.1.0
┃ ⏳︎ review-shell
┣━━━ Builds           │ Uploads   │ Host
┃        │ ✔︎ 1 │      │     │     │ localhost
┃        │     │      │     │ ↑︎ 1 │ ssh-ng://nix@ryan.dse.in.tum.de
┗━ ∑︎ ⏵︎ 0 │ ✔︎ 1 │ ⏳︎ 2 │ ↑︎ 0 │ ↑︎ 1 │ ⚠︎ Exited after 1 build failures at 20:45:15 after 25s

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/257297

1 package failed to build:
nufmt
```
