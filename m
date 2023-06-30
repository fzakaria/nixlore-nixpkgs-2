From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 23:16:00 +0000
Message-ID: <240433.rc1248334377@nixpkgs.nixlore.dev>
In-Reply-To: <240433.rc1248316091@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.rc1248316091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1248334377
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -314,495 +368,1016 @@ rec {
> [...]
> +              '';
> +              passthru.isFromBootstrapFiles = true;
> +            };
> +          });
> +        in
> +        # Define `release_version` as a `*`, so it’s interpreted as a glob. This is necessary
> +        # because the version of clang in the bootstrap tools is not known ahead of time. This
> +        # should be safe because the bootstrap tools should never contain multiple clangs.

Yeah, that’s gross. I pushed an updated rework that doesn’t do that. It uses `builtins.readPath` to get the version and asserts that there is only one.
