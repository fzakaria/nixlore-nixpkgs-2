From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] weblate: init at 4.13.1, add module
Date: Fri, 02 Sep 2022 13:43:15 +0000
Message-ID: <169797.rc961694348@nixpkgs.nixlore.dev>
In-Reply-To: <169797.rc961041926@nixpkgs.nixlore.dev>
References: <169797@nixpkgs.nixlore.dev> <169797.rc961041926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169797#discussion_r961694348
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/weblate.nix b/nixos/modules/services/web-apps/weblate.nix
> @@ -0,0 +1,398 @@
> [...]
> +  };
> +  environment = {
> +    PYTHONPATH = "${settings_py}";
> +    DJANGO_SETTINGS_MODULE = "settings";
> +    GI_TYPELIB_PATH = "${pkgs.pango.out}/lib/girepository-1.0:${pkgs.harfbuzz}/lib/girepository-1.0";
> +  };
> +  weblate-env = pkgs.writeShellScriptBin
> +    "weblate-env"

But why would one want to run the package outside NixOS in the first place?
Upstreams intention seems to be, that you download the git repository on your server, run a few install scripts and then edit the settings.py by hand to your likings. Before you edit the file, their software isn't usable as well. I don't see why we should offer a way to use Weblate outside of a deployment framework, when upstream doesn't.
