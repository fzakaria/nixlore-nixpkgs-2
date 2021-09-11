From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Lemmy UI: init at 0.12.2
Date: Sat, 11 Sep 2021 14:12:27 +0000
Message-ID: <137186.rc706618091@nixpkgs.nixlore.dev>
In-Reply-To: <137186.rc706602430@nixpkgs.nixlore.dev>
References: <137186@nixpkgs.nixlore.dev> <137186.rc706602430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137186#discussion_r706618091
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/lemmy/ui.nix b/pkgs/servers/web-apps/lemmy/ui.nix
> @@ -0,0 +1,82 @@
> [...]
> +      buildInputs = [ libsass pkg-config python3 ];
> +      postInstall = ''
> +        LIBSASS_EXT=auto yarn --offline run build
> +        rm build/config.gypi
> +      '';
> +
> +      dontFixup = true;
> +

There are errors on some patchelf things, we can try again and post the errors
