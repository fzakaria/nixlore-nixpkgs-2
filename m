From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdt-language-server: init at 1.8.0
Date: Sat, 23 Oct 2021 07:56:02 +0000
Message-ID: <99330.rc734939633@nixpkgs.nixlore.dev>
In-Reply-To: <99330.rc559244847@nixpkgs.nixlore.dev>
References: <99330@nixpkgs.nixlore.dev> <99330.rc559244847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99330#discussion_r734939633
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/jdt-language-server/default.nix b/pkgs/development/tools/jdt-language-server/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +      # The wrapper script will create a directory in the user's cache, copy in the config
> +      # files since this dir can't be read-only, and by default use this as the runtime dir.
> +      #
> +      # The following options are required as per the upstream documentation:
> +      #
> +      #   -Declipse.application=org.eclipse.jdt.ls.core.id1
> +      #   -Dosgi.bundles.defaultStartLevel=4
> +      #   -Declipse.product=org.eclipse.jdt.ls.core.product

I'd leave this as is unless you can point to somewhere documenting that this isn't needed. The README has been updated again and again, and no one has suggested simplifying this (e.g. [Pull #1887](https://github.com/eclipse/eclipse.jdt.ls/pull/1887)
