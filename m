From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inform6: init at 6.34-6.12.2
Date: Thu, 30 Jul 2020 12:21:05 +0000
Message-ID: <94105.rc462956238@nixpkgs.nixlore.dev>
In-Reply-To: <94105.rc462735955@nixpkgs.nixlore.dev>
References: <94105@nixpkgs.nixlore.dev> <94105.rc462735955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94105#discussion_r462956238
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/inform6/default.nix b/pkgs/development/compilers/inform6/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  buildPhase = ''
> +    make PREFIX=$out
> +  '';
> +
> +  installPhase = ''
> +    make install PREFIX=$out
> +  '';

I tested this and it turns out I do need both `buildFlags` and `installFlags`. This is reflected in the latest version of my changes.
