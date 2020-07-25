From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos-generate-config: add Rust stub with tests
Date: Sat, 25 Jul 2020 06:41:43 +0000
Message-ID: <91353.rc460373406@nixpkgs.nixlore.dev>
In-Reply-To: <91353.rc446120628@nixpkgs.nixlore.dev>
References: <91353@nixpkgs.nixlore.dev> <91353.rc446120628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91353#discussion_r460373406
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config/templates/hardware-configuration.nix.tera b/nixos/modules/installer/tools/nixos-generate-config/templates/hardware-configuration.nix.tera
> @@ -0,0 +1,29 @@
> [...]
> +{
> +  imports = {{ imports }};
> +
> +  boot.initrd.availableKernelModules = {{ initrd_available_kernel_modules }};
> +  boot.initrd.kernelModules = {{ initrd_kernel_modules }};
> +  boot.kernelModules = {{ kernel_modules }};
> +  boot.extraModulePackages = {{ module_packages }};
> +{%- for fs in filesystems %}

I had hoped it would be comparably readable to Tera, but it didn't turn out as well as I'd hoped.  The explicit string concatenation (line 56) could be replaced with [`Itertools::format`](https://docs.rs/itertools/0.9.0/itertools/trait.Itertools.html#method.format) ([adjusted Playground sketch](https://play.rust-lang.org/?version=stable&mode=debug&edition=2018&gist=1249791d41d90a737089f270813f2d25)).  Using that itertools method for the loop (and also to simplify the `Display` implementation for `NixList`) increases the number of lines of assembly code to which this minimal example compiles by 11%; presumably the effect would be proportionally smaller for a real program — but then I don't wager Tera will be large enough to be a problem.

Perhaps the largest difference to me between the two approaches (to be clear, I don't mean to say either is superior for it) is that in the Tera templates one has the structure of the output file and loop logic inlined together whereas with `fmt` parts of the output file such as the list of filesystems necessarily get broken out, like smaller functions being factored out of a larger function.
