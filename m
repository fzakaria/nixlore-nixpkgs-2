From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: build from source
Date: Thu, 13 Jul 2023 19:13:19 +0000
Message-ID: <218923.rc1262962172@nixpkgs.nixlore.dev>
In-Reply-To: <218923.rc1259756300@nixpkgs.nixlore.dev>
References: <218923@nixpkgs.nixlore.dev> <218923.rc1259756300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218923#discussion_r1262962172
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

We usually just still have packages use latest nodejs until it's a problem, but also a lot of the upstreams I've dealt with only leave very outdated runtimes in there when it works fine on newer, non-EOL versions

I don't mind too much either way and nodejs_18 is still fine enough, so I'll mark this resolved
