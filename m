From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bastet: fix build against upcoming ncurses-6.3
Date: Wed, 03 Nov 2021 10:00:21 +0000
Message-ID: <144380.rc741771896@nixpkgs.nixlore.dev>
In-Reply-To: <144380.patch.bd7499ed6171@nixpkgs.nixlore.dev>
References: <144380@nixpkgs.nixlore.dev> <144380.patch.bd7499ed6171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144380#discussion_r741771896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/bastet/default.nix b/pkgs/games/bastet/default.nix
> @@ -18,6 +18,14 @@ stdenv.mkDerivation rec {
>        url = "https://github.com/fph/bastet/commit/0e03f8d4d6bc6949cf1c447e632ce0d1b98c4be1.patch";
>        sha256 = "1475hisbm44jirsrhdlnddppsyn83xmvcx09gfkm9drcix05alzj";
>      })
> +
> +    # Fix pending upstream inclusion for ncurses-6.3:
> +    #  https://github.com/fph/bastet/pull/21
> +    (fetchpatch {
> +      name = "ncurses-6.3";

```suggestion
      name = "ncurses-6.3.patch";
```
