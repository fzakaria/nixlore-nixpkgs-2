From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix code snippet for installing Agda
Date: Mon, 15 Feb 2021 11:33:15 +0000
Message-ID: <110491.rc576127914@nixpkgs.nixlore.dev>
In-Reply-To: <110491.rc575142288@nixpkgs.nixlore.dev>
References: <110491@nixpkgs.nixlore.dev> <110491.rc575142288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110491#discussion_r576127914
X-GitHub-Login: alexarice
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

I get the impression that the intended audience of people reading the language parts of nixpkgs manual are people who already use nix and what to know how to use language X in nix
