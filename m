From: "WizardUli" <WizardUli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang python bindings
Date: Sun, 05 Sep 2021 20:20:21 +0000
Message-ID: <89214.c913221521@nixpkgs.nixlore.dev>
In-Reply-To: <89214@nixpkgs.nixlore.dev>
References: <89214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89214#issuecomment-913221521
X-GitHub-Login: WizardUli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have a look at 5b2bbd54b2052b3eef34838ef1e71db83baf0053.
You can build it by `nix build .#python3Packages.libclang_12` or `nix-build ./. -A python3Packages.libclang_12`
and you can drop into a shell with clang bindings installed by:
```
nix-shell -E 'let pkgs = import ./. {}; in pkgs.mkShell { packages = [ (pkgs.python3.withPackages (ps: with ps; [ libclang_12 ])) ]; }'
```
