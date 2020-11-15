From: "malob" <malob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: impossible to link (ld / clang) liboping on macOS Big Sur 11 Beta
Date: Sun, 15 Nov 2020 21:36:32 +0000
Message-ID: <91748.c727641022@nixpkgs.nixlore.dev>
In-Reply-To: <91748@nixpkgs.nixlore.dev>
References: <91748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91748#issuecomment-727641022
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nasyxx, @tscholak, I was able to get things working on Big Sur by targeting the `staging-next` branch. I don't use `nix-channel` to manage my package sets but instead manage my them with `niv` by symlinking in a custom folder to replace `~/.nix-defexpr` (more details in the first bullet [here](https://github.com/malob/nixpkgs#notable-features)).

But nothing that fancy is required, you should be able to do something like the following:
```
nix-channel --add https://github.com/NixOS/nixpkgs/archive/staging-next.tar.gz nixpkgs
nix-channel update
```

Do note though that building from `staging-next` will cause a **very large** number of rebuilds (since there will be fewer cache hits), and will likely take a long time.
