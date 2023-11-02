From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zutty: init at 0.14
Date: Thu, 02 Nov 2023 15:32:44 +0000
Message-ID: <257156.rc1380341764@nixpkgs.nixlore.dev>
In-Reply-To: <257156.patch.a2a68253ef04@nixpkgs.nixlore.dev>
References: <257156@nixpkgs.nixlore.dev> <257156.patch.a2a68253ef04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257156#discussion_r1380341764
X-GitHub-Login: wegank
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

I'd probably add a `isNixOS ? true` and set the path to `/run/current-system/sw/share/X11/fonts` accordingly.
