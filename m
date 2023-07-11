From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-cli: build from source
Date: Tue, 11 Jul 2023 14:05:20 +0000
Message-ID: <218923.rc1259790923@nixpkgs.nixlore.dev>
In-Reply-To: <218923.rc1259756300@nixpkgs.nixlore.dev>
References: <218923@nixpkgs.nixlore.dev> <218923.rc1259756300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218923#discussion_r1259790923
X-GitHub-Login: dotlambda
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

I think bitwarden-cli only builds with Node.js 18:
```json
"engines": {
  "node": "~18",
  "npm": "~9"
}
```
Thus I want to prevent it from breaking if `nodejs` starts pointing to a newer version.
