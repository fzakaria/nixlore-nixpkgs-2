From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenkey: 0.9 -> 1.2
Date: Mon, 17 Aug 2020 15:14:41 +0000
Message-ID: <95437.rc471548703@nixpkgs.nixlore.dev>
In-Reply-To: <95437.rc471442489@nixpkgs.nixlore.dev>
References: <95437@nixpkgs.nixlore.dev> <95437.rc471442489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95437#discussion_r471548703
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/screenkey/default.nix b/pkgs/applications/video/screenkey/default.nix
> @@ -1,53 +1,65 @@
> [...]
>      intltool
> -
> +    # We are not sure why is this needed, but without it we get "file: command
> +    # not found" errors during build.
> +    file
> +    # This is here and not in buildInputs to avoid scrictDeps issue:
> +    # https://github.com/NixOS/nixpkgs/issues/56943
> +    gobject-introspection

We add `gobject-introspection` for a setup hook so it should go to `nativeBuildInputs`. But that is currently broken with `strictDeps = true` (default in Python packages).
