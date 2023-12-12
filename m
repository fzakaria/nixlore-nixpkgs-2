From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 12 Dec 2023 21:43:29 +0000
Message-ID: <225513.rc1424606015@nixpkgs.nixlore.dev>
In-Reply-To: <225513.patch.c8f0d302c1a8@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.patch.c8f0d302c1a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1424606015
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/julia.section.md b/doc/languages-frameworks/julia.section.md
> @@ -0,0 +1,40 @@
> [...]
> +
> +```sh
> +nix run --impure --expr 'with import /path/to/nixpkgs {}; (julia.withPackages ["Plots"])'
> +```
> +
> +### Arguments {#julia-withpackage-arguments}
> +
> +* `precompile`: Whether to run `Pkg.precompile()` on the generated environment. This will make package imports faster, but may fail in some cases. For example, there is an upstream issue with `Gtk.jl` that prevents precompilation from working in the Nix build sandbox, because the precompiled code tries to access a display. Packages like this will work fine if you build with `precompile=false`, and then precompile as needed once your environment starts. Defaults to `true`.

```suggestion
* `precompile`: Whether to run `Pkg.precompile()` on the generated environment.

  This will make package imports faster, but may fail in some cases. For example, there is an upstream issue with `Gtk.jl` that prevents precompilation from working in the Nix build sandbox, because the precompiled code tries to access a display. Packages like this will work fine if you build with `precompile=false`, and then precompile as needed once your environment starts. Defaults to `true`.
```

Please generally use a short introductory line and put details in a nested paragraph. Otherwise you'll have a wall of text that is hard to skim.
