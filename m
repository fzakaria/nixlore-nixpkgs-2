From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 13.12.4 -> 14.0.1
Date: Thu, 24 Jun 2021 23:09:06 +0000
Message-ID: <127824.rc658344964@nixpkgs.nixlore.dev>
In-Reply-To: <127824.rc658257009@nixpkgs.nixlore.dev>
References: <127824@nixpkgs.nixlore.dev> <127824.rc658257009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127824#discussion_r658344964
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
> @@ -63,6 +63,8 @@ import ./make-test-python.nix ({ pkgs, lib, ...} : with lib; {
>            jwsFile = pkgs.runCommand "oidcKeyBase" {} "${pkgs.openssl}/bin/openssl genrsa 2048 > $out";
>          };
>        };
> +
> +      services.postgresql.package = pkgs.postgresql_13;

Oh! It is. We will need something like this for the backport, since the default version for stateVersion==21.05 is PostgreSQL 11.
