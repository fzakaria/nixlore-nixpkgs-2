From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager fails to build
Date: Sat, 17 Jul 2021 14:44:45 +0000
Message-ID: <130314.c881909483@nixpkgs.nixlore.dev>
In-Reply-To: <130314@nixpkgs.nixlore.dev>
References: <130314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130314#issuecomment-881909483
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose running
```sh
git clone https://github.com/zseri/nixos-configs zseri-nixos-configs
cd zseri-nixos-configs
git checkout f6479de2a4c5637ed1642d9ae27f97de3749da87
nix build -v -L --keep-failed --experimental-features 'ca-derivations ca-references flakes nix-command' --extra-substituters 'https://cache.ytrizja.de' --extra-trusted-public-keys 'cache.ytrizja.de:iZzXw6+kwvY/6CZMufK+dul5i44nJeJ3rsYg2HNpLQc= orca.int.ytrizja.de:K7RV1HcWYIUaOe4tyMeo3EwuhkKpAdHtDSPDR3vmp1I=' --fallback '.#'nixosConfigurations.burton.config.system.build.toplevel
```
as a trusted user with a recent enough nix (e.g. probably build from https://github.com/NixOS/nix, master branch) should work.
