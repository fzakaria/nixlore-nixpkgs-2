From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: put packages in a different scope
Date: Sun, 16 Jul 2023 17:53:48 +0000
Message-ID: <243679.rc1264721427@nixpkgs.nixlore.dev>
In-Reply-To: <243679.rc1264597171@nixpkgs.nixlore.dev>
References: <243679@nixpkgs.nixlore.dev> <243679.rc1264597171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243679#discussion_r1264721427
X-GitHub-Login: lucasew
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

The top level emacs packages are in top-level

Only stuff about the different sources like ELPA and MELPA are in emacs folder
