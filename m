From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Tue, 15 Dec 2020 23:20:47 +0000
Message-ID: <99330.rc543758940@nixpkgs.nixlore.dev>
In-Reply-To: <99330.patch.0202ad1ef92e@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.patch.0202ad1ef92e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r543758940
X-GitHub-Login: fzakaria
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

What's this used for ? Should it be XDG_CACHE or something similar?
