From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Haunt update
Date: Fri, 06 Aug 2021 07:17:21 +0000
Message-ID: <132856.rc684003952@nixpkgs.nixlore.dev>
In-Reply-To: <132856.rc683984611@nixpkgs.nixlore.dev>
References: <132856@nixpkgs.nixlore.dev> <132856.rc683984611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132856#discussion_r684003952
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/guile/3.0.nix b/pkgs/development/interpreters/guile/3.0.nix
> @@ -0,0 +1,129 @@
> [...]
> +    });
> +
> +  # Explicitly link against libgcc_s, to work around the infamous
> +  # "libgcc_s.so.1 must be installed for pthread_cancel to work".
> +
> +  # don't have "libgcc_s.so.1" on darwin
> +  LDFLAGS = lib.optionalString
> +    (!stdenv.isDarwin && !stdenv.hostPlatform.isStatic) "-lgcc_s";

80-char line break from autoformat
