From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klipper: init at 0.8.0
Date: Fri, 09 Oct 2020 18:37:04 +0000
Message-ID: <98917.rc502608204@nixpkgs.nixlore.dev>
In-Reply-To: <98917.rc502333361@nixpkgs.nixlore.dev>
References: <98917@nixpkgs.nixlore.dev> <98917.rc502333361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98917#discussion_r502608204
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  # NB: We don't move the main entry point into `/bin`, or even symlink it,
> +  # because it uses relative paths to find necessary modules. We could wrap but
> +  # this is used 99% of the time as a service, so it's not worth the effort.
> +  installPhase = ''
> +    mkdir -p $out/lib
> +    cp -r ./* $out/lib
> +
> +    chmod 755 $out/lib/klippy.py

By FHS convention, we should not put stuff directly to `$out/lib`, other than libraries that stuff can link against. Private libraries and other similar things would go to `$pkglibdir` (`$prefix/lib/$project_name`).
