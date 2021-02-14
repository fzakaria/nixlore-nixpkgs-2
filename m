From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix code snippet for installing Agda
Date: Sun, 14 Feb 2021 22:30:01 +0000
Message-ID: <110491.rc575874695@nixpkgs.nixlore.dev>
In-Reply-To: <110491.rc575142288@nixpkgs.nixlore.dev>
References: <110491@nixpkgs.nixlore.dev> <110491.rc575142288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110491#discussion_r575874695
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

> I am unconvinced by having a tutorial for how to use nix-shell inside the agda documentation. I just feel that it makes it harder to actually access the information about agda?

I get your point. But on the other hand it turns out that installing Agda is not easy for many people. Nix could help with that. Therefore it would we nice to have a tutorial of some sort addressing readers new to Agda *and* Nix. Would something new like https://agda4nix.readthedocs.io/ make more sense to you?
