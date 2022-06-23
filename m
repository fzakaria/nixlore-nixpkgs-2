From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] makePkgconfigItem: init new function to generate pc files
Date: Thu, 23 Jun 2022 02:03:05 +0000
Message-ID: <178567.rc904452796@nixpkgs.nixlore.dev>
In-Reply-To: <178567.patch.7249b8a2f331@nixpkgs.nixlore.dev>
References: <178567@nixpkgs.nixlore.dev> <178567.patch.7249b8a2f331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178567#discussion_r904452796
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/make-pkgconfigitem/default.nix b/pkgs/build-support/make-pkgconfigitem/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    "Requires.private" = requiresPrivate;
> +    "Conflicts" = conflicts;
> +    "Cflags" = cflags;
> +    "Libs" = libs;
> +    "Libs.private" = libsPrivate;
> +  };
> +
> +  renderVariable = name: value: if (value != null && value != [ ]) then "${name}=${replacePlaceholderAndListToString value}" else null;

A multiline break would be cool to keep it readable.

Also I believe it is the case of using `lib.optional`.
