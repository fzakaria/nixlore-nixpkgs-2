From: "podocarp" <podocarp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sioyek: init at 1.1.0
Date: Fri, 08 Apr 2022 12:34:11 +0000
Message-ID: <167023.rc846065804@nixpkgs.nixlore.dev>
In-Reply-To: <167023.rc841246791@nixpkgs.nixlore.dev>
References: <167023@nixpkgs.nixlore.dev> <167023.rc841246791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167023#discussion_r846065804
X-GitHub-Login: podocarp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sioyek/default.nix b/pkgs/applications/misc/sioyek/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    qmake pdf_viewer_build_config.pro
> +    make
> +  '';
> +
> +  installPhase = ''
> +    install -Dm755 sioyek $out/bin/sioyek
> +    install -Dm644 tutorial.pdf $out/bin/tutorial.pdf
> +    install -Dm644 -t $out/bin/ pdf_viewer/{keys,prefs}.config

Unfortunately I'm not sure how the paths work in this program, but it defaults to `/bin`. In any case these are the default configs, not the user configs, but they do still need to be loaded.

```
default_config_path: /nix/store/54kvg20fhmf7iq5091vddc3ksg062vq6-sioyek-1.1.0/bin/prefs.config
Error: default_config_path: /nix/store/54kvg20fhmf7iq5091vddc3ksg062vq6-sioyek-1.1.0/bin/prefs.config doesn't exist!
default_keys_path: /nix/store/54kvg20fhmf7iq5091vddc3ksg062vq6-sioyek-1.1.0/bin/keys.config
Error: default_keys_path: /nix/store/54kvg20fhmf7iq5091vddc3ksg062vq6-sioyek-1.1.0/bin/keys.config doesn't exist!
```
