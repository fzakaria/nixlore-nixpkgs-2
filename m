From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firewalld: init at 1.1.1
Date: Sat, 30 Apr 2022 11:47:31 +0000
Message-ID: <170952.rc862347087@nixpkgs.nixlore.dev>
In-Reply-To: <170952.patch.aeeb5ebd00ad@nixpkgs.nixlore.dev>
References: <170952@nixpkgs.nixlore.dev> <170952.patch.aeeb5ebd00ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170952#discussion_r862347087
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/firewalld/default.nix b/pkgs/applications/networking/firewalld/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  ] ++ lib.optionals withGui [
> +    wrapGAppsHook
> +  ];
> +
> +  buildInputs = [
> +    glib
> +  ] ++ lib.optionals withGui [
> +    gobject-introspection

This is just for setup hook, right? It should likely go to `nativeBuildInputs` but `strictDeps` prevent it: https://github.com/NixOS/nixpkgs/issues/56943
