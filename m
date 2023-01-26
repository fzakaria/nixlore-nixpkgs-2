From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos-render-docs: init, use for some manual rendering to docbook
Date: Thu, 26 Jan 2023 20:21:55 +0000
Message-ID: <212684.rc1088303525@nixpkgs.nixlore.dev>
In-Reply-To: <212684.rc1088290437@nixpkgs.nixlore.dev>
References: <212684@nixpkgs.nixlore.dev> <212684.rc1088290437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212684#discussion_r1088303525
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

we hadn't noticed any, but on a closer look it seems that there are pytest caches laying around. that could be added to the global .gitignore matching the `__pycache__`/`.mypy_cache` entries.

**edit** looks like we didn't notice any because pytest already generated the correct gitignore files on its own.
