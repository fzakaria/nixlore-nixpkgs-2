From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: put packages in a different scope
Date: Sun, 16 Jul 2023 02:45:19 +0000
Message-ID: <243679.rc1264597030@nixpkgs.nixlore.dev>
In-Reply-To: <243679.patch.900215ca9159@nixpkgs.nixlore.dev>
References: <243679@nixpkgs.nixlore.dev> <243679.patch.900215ca9159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243679#discussion_r1264597030
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34102,68 +34102,14 @@ with pkgs;
> [...]
> -  pidgin-latex = callPackage ../applications/networking/instant-messengers/pidgin-plugins/pidgin-latex {
> -    texLive = texlive.combined.scheme-basic;
> -  };
> -
> -  pidgin-msn-pecan = callPackage ../applications/networking/instant-messengers/pidgin-plugins/msn-pecan { };
> -
> -  pidgin-mra = callPackage ../applications/networking/instant-messengers/pidgin-plugins/pidgin-mra { };
> +  pidginPackages = recurseIntoAttrs (callPackage ./pidgin-packages.nix { });

Put this file inside `pidgin/` directory.
