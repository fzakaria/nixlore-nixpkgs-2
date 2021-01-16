From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Sat, 16 Jan 2021 11:14:25 +0000
Message-ID: <99330.rc558841436@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc548247613@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc548247613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r558841436
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-language-server/default.nix b/pkgs/development/tools/jdt-language-server/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +      --add-flags "-Dlog.level=ALL" \
> +      --add-flags "-noverify" \
> +      --add-flags "-jar $launcher" \
> +      --add-flags "-configuration $runtime_dir/config_linux" \
> +      --add-flags "-data $runtime_dir/data\$PWD" \
> +      --add-flags "--add-modules=ALL-SYSTEM" \
> +      --add-flags "--add-opens java.base/java.util=ALL-UNNAMED" \
> +      --add-flags "--add-opens java.base/java.lang=ALL-UNNAMED"

I commented the flags that the user may want to change. The rest of them seem to be required and I don't see documentation in the project for what exactly they do (e.g. `-Declipse.application`, `-Dosgi.bundles.defaultStartLevel`). [`-noverify` is deprecated](https://bugs.openjdk.java.net/browse/JDK-8218003), but I don't see any documentation of why it should be set.
