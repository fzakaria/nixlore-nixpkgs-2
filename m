From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Fri, 27 Jan 2023 18:44:03 +0000
Message-ID: <212684.rc1089300432@nixpkgs.nixlore.dev>
In-Reply-To: <212684.rc1088290437@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.rc1088290437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1089300432
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/default.nix b/pkgs/tools/nix/nixos-render-docs/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +in
> +
> +python.pkgs.buildPythonApplication {
> +  pname = "nixos-render-docs";
> +  version = "0.0";
> +  format = "pyproject";
> +
> +  src = ./src;

added a bit of gitignore-based filtering now to keep even non-flake builds clean of caches. shouldn't make that much of a difference in practice, but who knows.

**edit**: the nice approach turned out to use IFD, so that had to go :sweat: a static list of extra excludes for `cleanSourceWith` should also work well enough though.
