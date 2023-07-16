From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: put packages in a different scope
Date: Sun, 16 Jul 2023 02:47:07 +0000
Message-ID: <243679.rc1264597171@nixpkgs.nixlore.dev>
In-Reply-To: <243679.r1531649438@nixpkgs.nixlore.dev>
References: <243679@nixpkgs.nixlore.dev> <243679.r1531649438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243679#discussion_r1264597171
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/pidgin-packages.nix b/pkgs/top-level/pidgin-packages.nix
> @@ -0,0 +1,70 @@
> [...]
> +      withOpenssl = config.pidgin.openssl or true;
> +      withGnutls = config.pidgin.gnutls or false;
> +      plugins = [];
> +    };
> +
> +    pidginPackages = self;
> +
> +    pidgin-indicator = callPackage ../applications/networking/instant-messengers/pidgin-plugins/pidgin-indicator { };

It should be inside `pidgin` directory too, in a simila way we do with Emacs Lisp packages.
