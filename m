From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: build from source
Date: Tue, 11 Jul 2023 13:40:24 +0000
Message-ID: <218923.rc1259756300@nixpkgs.nixlore.dev>
In-Reply-To: <218923.patch.2995a890b547@nixpkgs.nixlore.dev>
References: <218923@nixpkgs.nixlore.dev> <218923.patch.2995a890b547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218923#discussion_r1259756300
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/bitwarden/cli.nix b/pkgs/tools/security/bitwarden/cli.nix
> @@ -0,0 +1,43 @@
> [...]
> +, buildNpmPackage
> +, nodejs-18_x
> +, fetchFromGitHub
> +, python3
> +}:
> +
> +let
> +  buildNpmPackage' = buildNpmPackage.override { nodejs = nodejs-18_x; };

Do we need our own `buildNpmPackage'` here when `nodejs` already defaults to `nodejs_18`?

Also this PR needs to be rebased if you do need to override this because `nodejs-18_x` has been renamed to `nodejs_18`
