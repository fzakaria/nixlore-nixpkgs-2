From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix code snippet for installing Agda
Date: Mon, 15 Feb 2021 11:34:21 +0000
Message-ID: <110491.rc576128529@nixpkgs.nixlore.dev>
In-Reply-To: <110491.rc575142288@nixpkgs.nixlore.dev>
References: <110491@nixpkgs.nixlore.dev> <110491.rc575142288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110491#discussion_r576128529
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -2,34 +2,126 @@
> [...]
> +Agda is available as the [agda](https://search.nixos.org/packages?channel=unstable&show=agda&from=0&size=30&sort=relevance&query=agda)
> +package and can be installed using `nix-env` although creating a `shell.nix` file in your project is preffered
> +
>  ```
> -$ nix-env -iA agda
> +{ nixpkgs ? <nixpkgs> }:
> +with (import nixpkgs {});
> +stdenv.mkDerivation {

> That, or an entry in agda.readthedocs.io. The nixpkgs manual should probably not start to introduce general concepts in the middle of a language specific section. But you can of course link to other parts in the manual that explains `nix-shell` and `mkShell` (or even write that part, if it's missing), and then go on using them here without introducing them here.

Maybe referencing/improving the nixpkgs manual is the overall better approach. I'll dig into that.
