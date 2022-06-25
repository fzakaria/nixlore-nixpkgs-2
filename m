From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improving NixOS support of flake
Date: Sat, 25 Jun 2022 21:53:52 +0000
Message-ID: <178837.c1166367483@nixpkgs.nixlore.dev>
In-Reply-To: <178837@nixpkgs.nixlore.dev>
References: <178837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178837#issuecomment-1166367483
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> nixosConfigurations.foo = nixpkgs.lib.nixosSystem {
>   modules = [ { system.nixos.configurationRevision = self.rev; } ./configuration.nix ];
> }
> ```

I am using a similar approach, plus the `mkIf (self ? rev)` part, which avoids an error if the repo is dirty.

While putting `configurationRevision` explicitly into `modules` makes debugging the potential issue of unnecessary redeployments more straightforward, it might also be viewed as leakage of an internal design: everyone has to write the same piece of code correctly, and compatibility issues might arise should something about the attribute `configurationRevision` be changed in the future.

So, how about we provide a standard module for setting `configurationRevision`, and warn the possibility of unnecessary redeployments in its description? This should combine the advantages of both sides.
