From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixpkgs.lib: add mapDefaultSystem/mapSystem
Date: Sat, 29 May 2021 20:17:51 +0000
Message-ID: <124866.rc641980211@nixpkgs.nixlore.dev>
In-Reply-To: <124866.rc641979046@nixpkgs.nixlore.dev>
References: <124866@nixpkgs.nixlore.dev> <124866.rc641979046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124866#discussion_r641980211
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake-utils.nix b/lib/flake-utils.nix
> @@ -0,0 +1,66 @@
> [...]
> +     Usage in a nix flake:
> +       {
> +         description = "Flake demo";
> +
> +         inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
> +
> +         outputs = { self, nixpkgs }:
> +           nixpkgs.lib.mapDefaultSystems self.inputs (inputs:

I like it, but I wonder if this is a bad role model, if what this article has a point https://blog.ysndr.de/posts/internals/2021-01-01-flake-ification/
I looked up the reference there, didn't see Eelco mentioning issues with non-explicit outputs arguments.
But I may have missed it.

```
Another issue you might come across:

{...}:
let
...
in {
  inherit shell app some-other-app;
}
How do you know what to import, what does it do? There are simply no inherent semantics and also no conventions.

Additionally to this Eelco also lists some more issues with this. Firstly, due to missing strong conventions and semantics composing packages is difficult, or not nice of an experience for the user. It also means that discovering packages can not be automated easily.
```
