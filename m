From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs module for custom kernel
Date: Mon, 18 Apr 2022 04:58:26 +0000
Message-ID: <168987.c1101095060@nixpkgs.nixlore.dev>
In-Reply-To: <168987@nixpkgs.nixlore.dev>
References: <168987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168987#issuecomment-1101095060
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like nixos-hardware's surface kernel expression doesn't respect kernel patch overrides.
```
$ nix repl "<nixpkgs>"
nix-repl> l = callPackage <nixos-hardware/microsoft/surface/kernel/linux-5.16.11.nix> {}
nix-repl> l.kernel
«derivation /nix/store/8j7nb3a635m6qwj9mfbnplajd9ldi0vy-linux-5.16.11.drv»
nix-repl> l' = l.extend (self: super: { kernel = super.kernel.override (o: { kernelPatches = throw "foo"; }); })
nix-repl> l'.kernel
«derivation /nix/store/8j7nb3a635m6qwj9mfbnplajd9ldi0vy-linux-5.16.11.drv»
```
If kernel patches were being properly respected, the last command would have thrown an error. Instead it returned exactly the same derivation.
