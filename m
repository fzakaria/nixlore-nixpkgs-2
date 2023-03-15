From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpdPackages.mod_tile: Update and use cmake to build mod_tile.so and renderd
Date: Wed, 15 Mar 2023 21:37:35 +0000
Message-ID: <221357.rc1137800035@nixpkgs.nixlore.dev>
In-Reply-To: <221357.patch.40fa259b7e34@nixpkgs.nixlore.dev>
References: <221357@nixpkgs.nixlore.dev> <221357.patch.40fa259b7e34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221357#discussion_r1137800035
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_tile/default.nix b/pkgs/servers/http/apache-modules/mod_tile/default.nix
> @@ -1,77 +1,66 @@
> [...]
>      apacheHttpd
>      apr
> +    aprutil
> +    boost
>      cairo
> +    curl
> +    glib
> +    gtk2

`gtk2` is a very odd dependency to see in `apache` module. `gtk-2` being old and deprecated has numerous problems as a library. Is it needed here? Or maybe it could be disabled at build time?
