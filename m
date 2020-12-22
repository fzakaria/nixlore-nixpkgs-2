From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Tue, 22 Dec 2020 20:39:35 +0000
Message-ID: <99330.rc547496868@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc543758940@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc543758940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r547496868
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-language-server/default.nix b/pkgs/development/tools/jdt-language-server/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +
> +    # Get latest version of launcher jar
> +    # e.g. org.eclipse.equinox.launcher_1.5.800.v20200727-1323.jar
> +    launcher="$(ls $out/share/java/plugins/org.eclipse.equinox.launcher_* | sort -V | tail -n1)"
> +
> +    # jdt-language-server needs to write to config location, so we create a temp
> +    # directory each time and copy the config_linux/ file there
> +    runtime_dir=/tmp/jdt-language-server

Correction to the above - it might make sense to omit arguments _after_ `-configuration` and allow the user to specify them.

I believe `-configuration` should be specified by packagers, since it's just a platform-specific directory (e.g. `config_linux/`, `config_mac/`).
