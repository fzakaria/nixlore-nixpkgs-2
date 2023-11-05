From: "quag" <quag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zutty: init at 0.14
Date: Sun, 05 Nov 2023 19:40:28 +0000
Message-ID: <257156.rc1382634566@nixpkgs.nixlore.dev>
In-Reply-To: <257156.rc1380341764@nixpkgs.nixlore.dev>
References: <257156@nixpkgs.nixlore.dev> <257156.rc1380341764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257156#discussion_r1382634566
X-GitHub-Login: quag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zu/zutty/package.nix b/pkgs/by-name/zu/zutty/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    rev = finalAttrs.version;
> +    hash = "sha256-b/q7hIi/U/GkKo+MIFX2wWnHZAy5rQGXNul3I1pxo1Q=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace src/options.h \
> +      --replace /usr/share/fonts ${ucs-fonts}/share/fonts
> +  '';

If we set the font path to /run/current-system/sw/share/X11/fonts, isn't there a risk that the ucs-fonts won't be installed, and zutty will fail to start as it can't find it's default font (9x18)?

I'm really not sure the right way to package zutty here. Perhaps make it so you can configure both the default font and the font path?
