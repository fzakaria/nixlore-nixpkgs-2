From: "kwshi" <kwshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openssl_1_1 mark as insecure/remove before 23.05 branchoff
Date: Sun, 04 Jun 2023 06:33:25 +0000
Message-ID: <210452.c1575423011@nixpkgs.nixlore.dev>
In-Reply-To: <210452@nixpkgs.nixlore.dev>
References: <210452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210452#issuecomment-1575423011
X-GitHub-Login: kwshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Note: all these comments assume having run `export NIXPKGS_ALLOW_INSECURE=1` and running each `nix why-depend` or `nix-build` command with the `--impure` flag.)

What's the equivalent of these commands on a flake-based system? I tried something like (`flax` is the name of my nixos configuration hostname)
```bash
nix why-depends '.#nixosConfigurations.flax.config.system.build.toplevel' 'github:NixOS/nixpkgs/nixos-23.05#openssl_1_1'
```
but this fails with the error message:
```
error: argument 'github:NixOS/nixpkgs/nixos-23.05#openssl_1_1' should evaluate to one store path
```

What's up with that? How do I troubleshoot this?

---

EDIT: by sheer trial and error, I seem to have narrowed the offending openssl derivation path on my system to be `/nix/store/a58v6jcqyfhr9s04q46f5drxbya3zvr1-openssl-1.1.1u/`. So the following command seems to work:
```bash
nix why-depends '.#nixosConfigurations.flax.config.system.build.toplevel' '/nix/store/a58v6jcqyfhr9s04q46f5drxbya3zvr1-openssl-1.1.1u/'
```
As well as manually forcing the system to build, via something like
```bash
nix build '.#nixosConfigurations.flax.config.system.build.toplevel'
nix why-depends './result' '/nix/store/a58v6jcqyfhr9s04q46f5drxbya3zvr1-openssl-1.1.1u/
```
or, doing the most unsafe thing, i.e., overriding the deprecation by adding
```nix
nixpkgs.config.permittedInsecurePackages = [ "openssl-1.1.1u" ];
```
to the system configuration, rebuilding (`nixos-rebuild switch`), and then doing
```bash
nix why-depends '/run/current-system' '/nix/store/a58v6jcqyfhr9s04q46f5drxbya3zvr1-openssl-1.1.1u/'
```

(In fact, this is how I located the relevant openssl path in the first place-- by doing `ls -d /nix/store/*openssl-1.1.1u*', then trying the `nix why-depends /run/current-system ...` command for each folder I found.

This seems to work, but it's really quite suboptimal, and I have to imagine that there's a more correct/smart/less annoying way to go about figuring this out than brute trial-and-error.
