From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.postgresql: fix build
Date: Sat, 29 Apr 2023 16:08:20 +0000
Message-ID: <228349.rc1181097217@nixpkgs.nixlore.dev>
In-Reply-To: <228349.patch.8d4a81b1851b@nixpkgs.nixlore.dev>
References: <228349@nixpkgs.nixlore.dev> <228349.patch.8d4a81b1851b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228349#discussion_r1181097217
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -103,6 +103,25 @@ let
>        ./patches/hardcode-pgxs-path.patch
>        ./patches/specify_pkglibdir_at_runtime.patch
>        ./patches/findstring.patch
> +
> +      # Fix required for musl libc, but it can be applied everywhere
> +      (fetchpatch {

Since I don't know about darwin, I gotta ask: how does this behave there?
