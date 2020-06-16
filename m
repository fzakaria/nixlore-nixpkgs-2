From: "igsha" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3pystatus: 2019-06-10 -> 2020-07-14; fix desktop notifications
Date: Tue, 16 Jun 2020 08:26:09 +0000
Message-ID: <90456.rc440675206@nixpkgs.nixlore.dev>
In-Reply-To: <90456.patch.5360dec935e2@nixpkgs.nixlore.dev>
References: <90456@nixpkgs.nixlore.dev> <90456.patch.5360dec935e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90456#discussion_r440675206
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/pystatus.nix b/pkgs/applications/window-managers/i3/pystatus.nix
> @@ -1,31 +1,45 @@
> [...]
> -    sha256 = "12938860jbcly1xwhd71jvy2dff28pwv9kqh6mab1859148bzmcg";
> +    rev = "dad5eb0c5c8a2ecd20c37ade4732586c6e53f44b";
> +    sha256 = "18ygvkl92yr69kxsym57k1mc90asdxpz4b943i61qr0s4fc5n4mq";
>    };
>  
> -  propagatedBuildInputs = with python3Packages; [ keyring colour netifaces psutil basiciw ] ++
> -    [ libpulseaudio ] ++ extraLibs;
> +  buildInputs = [ libpulseaudio libnotify gobject-introspection ];

`libpulseaudio` goes to `LD_LIBRARY_PATH`, `gobject-introspection` to `GI_TYPELIB_PATH`. But what about `libnotify`? Are you sure that it is not needed for propagation at runtime?
