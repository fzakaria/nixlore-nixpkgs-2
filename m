From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improving NixOS support of flake
Date: Sat, 25 Jun 2022 16:29:11 +0000
Message-ID: <178837.c1166320267@nixpkgs.nixlore.dev>
In-Reply-To: <178837@nixpkgs.nixlore.dev>
References: <178837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178837#issuecomment-1166320267
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the least magical, and already supported:
```
nixosConfigurations.foo = nixpkgs.lib.nixosSystem {
  modules = [ { system.nixos.configurationRevision = self.rev; } ./configuration.nix ];
}
```
Every convenience steepens the far end of the learning curve.
The code above is somewhat self-explanatory and it is somewhat clear how its behavior could be modified.

> My understanding of this case is when the repository changes while the specific output is not affected.

I think this captures most if not all scenarios.

Suppose you're troubleshooting the problem, then if you have a vague idea of why every rev causes a redeployment, or if you've done a `nix-diff` on the generations, then having an `<x>.rev` subexpression right in your flake is likely quite helpful.

So I'd say the right solution is to document this, and perhaps to add it to `nixos-generate-config.pl` if that's going to generate a flake for you.
