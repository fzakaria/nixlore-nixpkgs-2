From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i3pystatus: 2019-06-10 -> 2020-07-14; fix desktop notifications
Date: Wed, 17 Jun 2020 07:53:20 +0000
Message-ID: <90456.rc441351811@nixpkgs.nixlore.dev>
In-Reply-To: <90456.rc440675206@nixpkgs.nixlore.dev>
References: <90456@nixpkgs.nixlore.dev> <90456.rc440675206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90456#discussion_r441351811
X-GitHub-Login: Mic92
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

`libnotify` is also in in `GI_TYPELIB_PATH`:
```
$ grep libnotify /nix/store/0cvngq5xlihgmal336xs784pmr6sdirx-i3pystatus-unstable-2020-06-12/bin/i3pystatus-python-interpreter
export GI_TYPELIB_PATH='/nix/store/lwzdlszgqahazib2i1zjkqdf8wfjx820-gdk-pixbuf-2.40.0/lib/girepository-1.0:/nix/store/gsjhvi2nbpbfkf6dcz6ibkl4pn3ksym5-libnotify-0.7.9/lib/girepository-1.0:/nix/store/d6sbxgycqpabzf87pymvk2s0d4dlzbqn-gobject-introspection-1.64.1/lib/girepository-1.0'
```
