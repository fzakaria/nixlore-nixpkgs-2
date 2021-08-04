From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkShellMinimal: Create an ultra minimal nix-shell
Date: Wed, 04 Aug 2021 16:27:18 +0000
Message-ID: <132617.rc682774407@nixpkgs.nixlore.dev>
In-Reply-To: <132617.rc682583757@nixpkgs.nixlore.dev>
References: <132617@nixpkgs.nixlore.dev> <132617.rc682583757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132617#discussion_r682774407
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/mkshell/minimal.nix b/pkgs/build-support/mkshell/minimal.nix
> @@ -0,0 +1,47 @@
> [...]
> +    echo
> +    echo "This derivation is not meant to be built, aborting";
> +    echo
> +    exit 1
> +  '';
> +
> +  system = builtins.currentSystem;
> +} // attrs)

well you need to be able to set environment variables so those should just be merged into the derivation.
Not sure if only merging _passthru_ is then correct.
For instance:
```nix
mkShellMinimal {
  name = "my-test-shell";
  packages = [ ripgrep ];
  FOO = bar;
  BAR = foo;
}
```
```bash
[nix-shell:~/code/nix/playground]$ echo $FOO
bar
```
