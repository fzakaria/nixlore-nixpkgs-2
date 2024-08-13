From: "jonboh" <jonboh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: When using pkgs.fetchgit with an SSH URL: "error: cannot run ssh: No such file or directory"
Date: Tue, 13 Aug 2024 09:57:42 +0000
Message-ID: <195117.c2285855251@nixpkgs.nixlore.dev>
In-Reply-To: <195117@nixpkgs.nixlore.dev>
References: <195117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195117#issuecomment-2285855251
X-GitHub-Login: jonboh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those hitting this issue using `rustPlatform.buildRustPackage`. 
Using `cargoLock.allowBuiltinFetchGit = true;` allows you to still use ssh and keep the repo private (the https solution won't work for private repos)
https://nixos.org/manual/nixpkgs/stable/#importing-a-cargo.lock-file
```nix
rustPlatform.buildRustPackage {
  cargoLock = {
    lockFile = ./Cargo.lock;
    allowBuiltinFetchGit = true;
  };
}
```
