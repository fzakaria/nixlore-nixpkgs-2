From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build arbitrary Julia package environments in Nixpkgs
Date: Tue, 12 Dec 2023 21:42:40 +0000
Message-ID: <225513.rc1424605287@nixpkgs.nixlore.dev>
In-Reply-To: <225513.patch.c8f0d302c1a8@nixpkgs.nixlore.dev>
References: <225513@nixpkgs.nixlore.dev> <225513.patch.c8f0d302c1a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225513#discussion_r1424605287
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/julia.section.md b/doc/languages-frameworks/julia.section.md
> @@ -0,0 +1,40 @@
> [...]
> +  precompile = false; # Turn off precompilation
> +}) ["Plots"]
> +```
> +
> +Here's a nice way to run a Julia environment with a shell one-liner:
> +
> +```sh
> +nix run --impure --expr 'with import /path/to/nixpkgs {}; (julia.withPackages ["Plots"])'

Although still not written, there is a policy of not using experimental Nix features in Nixpkgs documentation (and code AFAIK, although I might be wrong there).

```suggestion
nix-shell -p 'julia.withPackages ["Plots"]' --run julia
```

`--run julia` or whatever the executable is you want to run.
