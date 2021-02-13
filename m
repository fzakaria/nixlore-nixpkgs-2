From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: allow openssl override
Date: Sat, 13 Feb 2021 17:54:20 +0000
Message-ID: <112989.rc575694304@nixpkgs.nixlore.dev>
In-Reply-To: <112989.patch.fb0c10bbdb83@nixpkgs.nixlore.dev>
References: <112989@nixpkgs.nixlore.dev> <112989.patch.fb0c10bbdb83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112989#discussion_r575694304
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -1,5 +1,6 @@
>  { pkgs, lib, stdenv, fetchFromGitHub, makeWrapper, gawk, gnum4, gnused
> -, libxml2, libxslt, ncurses, openssl, perl, autoconf
> +, libxml2, libxslt, ncurses, perl, autoconf
> +, openssl ? null

```suggestion
, openssl
```

can be tested with ``nix-build -E "with import ./. {}; erlang.override { openssl = openssl_1_1; }"``.
