From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beetsPackages.filetote: init at 1.0.1
Date: Thu, 08 May 2025 16:52:30 +0000
Message-ID: <257943.rc2080101703@nixpkgs.nixlore.dev>
In-Reply-To: <257943.patch.1430e94237ef@nixpkgs.nixlore.dev>
References: <257943@nixpkgs.nixlore.dev> <257943.patch.1430e94237ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257943#discussion_r2080101703
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/plugins/filetote.nix b/pkgs/tools/audio/beets/plugins/filetote.nix
> @@ -0,0 +1,90 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-q+CWn8p7/16Z6mAzOfh0dqg96CO7X1u/jHPuhK61bVw=";
> +  };
> +
> +  postPatch = ''
> +    sed -i -e '/install_requires/,/\]/{/beets/d}' setup.py
> +    sed -i -e '/namespace_packages/d' setup.py
> +    printf 'from pkgutil import extend_path\n__path__ = extend_path(__path__, __name__)\n' >beetsplug/__init__.py

I'm not sure what this is for? The file [exists upstream](https://github.com/gtronset/beets-filetote/blob/v1.0.0/beetsplug/__init__.py) and has the same content, except with `__version__ = "1.0.0"` added. Is that a problem?
