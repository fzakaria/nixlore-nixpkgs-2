From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Fri, 02 Sep 2022 11:53:14 +0000
Message-ID: <169797.rc961594982@nixpkgs.nixlore.dev>
In-Reply-To: <169797.rc950828034@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev> <169797.rc950828034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#discussion_r961594982
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -0,0 +1,398 @@
> [...]
> +    ignore-sigpipe = true;
> +    ignore-write-errors = true;
> +    disable-write-exception = true;
> +  };
> +  environment = {
> +    PYTHONPATH = "${settings_py}";
> +    DJANGO_SETTINGS_MODULE = "settings";
> +    GI_TYPELIB_PATH = "${pkgs.pango.out}/lib/girepository-1.0:${pkgs.harfbuzz}/lib/girepository-1.0";

I'm currently trying to move the the gobject-introspection and PATH logic into the package, but I'm having a hard time properly doing that inside `mkPoetryApplication` and `buildPythonApplication`. Will try some more and report back.

But note that we can't completely remove the wrapping, as the `settings.py` is generated in the module. So the package itself will probably never be of much use outside the module.
