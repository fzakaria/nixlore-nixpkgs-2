From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to upgrade due to click-8.1.3 not supported for interpreter python 2.7
Date: Sun, 27 Nov 2022 14:37:28 +0000
Message-ID: <203198.c1328260293@nixpkgs.nixlore.dev>
In-Reply-To: <203198@nixpkgs.nixlore.dev>
References: <203198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203198#issuecomment-1328260293
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops I missed that part

You can try to see the dependency tree using (if you use flakes):
```
nix --experimental-features nix-command --experimental-features flake why-depends .#nixosConfigurations.hostname.config.system.build.toplevel .#python2Packages.click
```
I don't know the equivalent for classic expressions
