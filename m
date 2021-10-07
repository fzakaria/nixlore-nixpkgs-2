From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hushboard: init at 2021-03-17
Date: Thu, 07 Oct 2021 01:42:29 +0000
Message-ID: <140682.rc723788520@nixpkgs.nixlore.dev>
In-Reply-To: <140682.rc722865872@nixpkgs.nixlore.dev>
References: <140682@nixpkgs.nixlore.dev> <140682.rc722865872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140682#discussion_r723788520
X-GitHub-Login: keysmashes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hushboard/default.nix b/pkgs/applications/audio/hushboard/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +
> +  postInstall = ''
> +    # Fix tray icon, see e.g. https://github.com/NixOS/nixpkgs/pull/43421
> +    wrapProgram $out/bin/hushboard \
> +      --set GDK_PIXBUF_MODULE_FILE "${librsvg.out}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache"
> +
> +    mkdir -p $out/share/applications
> +    cp snap/gui/hushboard.desktop $out/share/applications

`copyDesktopIcons` doesn't seem to work or be referenced anywhere else. `copyDesktopItems` seems useful but doesn't do anything if I call it like that, and adding it to nativeBuildInputs and then doing `desktopItems = [ "snap/gui/hushboard.desktop" ];` fails weirdly:

```
Copying '' into '/nix/store/l0wir5gg0645hwbl45j9sf4ismgni31z-hushboard-unstable-2021-03-17/share/applications'
install: cannot stat '': No such file or directory
```

(also, just so I don't forget, I just noticed there's a `${SNAP}` in the upstream desktop entry that will need patching)
