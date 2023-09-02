From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] inkscape: 1.2.2 -> 1.3, lib2geom: 1.2.2 -> 1.3
Date: Sat, 02 Sep 2023 12:44:22 +0000
Message-ID: <245431.rc1313824049@nixpkgs.nixlore.dev>
In-Reply-To: <245431.patch.c5b219ec902d@nixpkgs.nixlore.dev>
References: <245431@nixpkgs.nixlore.dev> <245431.patch.c5b219ec902d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245431#discussion_r1313824049
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
> @@ -38,6 +38,7 @@
>  , python3
>  , substituteAll
>  , wrapGAppsHook
> +, libepoxy
>  , zlib
>  }:
>  let

Looking at the [list of required Python modules](https://inkscape.gitlab.io/extensions/python-dependencies.txt) linked from changelog, we also need the following:

- pyparsing (used by newly added hpgl parser extension)

The following listed modules do not appear to be used by anything:

- tinycss2
- filelock
