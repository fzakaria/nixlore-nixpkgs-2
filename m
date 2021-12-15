From: "shirakaba" <shirakaba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_PATH not set after upgrade to 21.11 / 2.4 (single-user installation on ArchLinux)
Date: Wed, 15 Dec 2021 16:38:23 +0000
Message-ID: <149791.c994964166@nixpkgs.nixlore.dev>
In-Reply-To: <149791@nixpkgs.nixlore.dev>
References: <149791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149791#issuecomment-994964166
X-GitHub-Login: shirakaba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/nix-community/home-manager/issues/2564#issuecomment-994943471, @rcerc recommended the following:

```sh
export NIX_PATH=${NIX_PATH:+$NIX_PATH:}$HOME/.nix-defexpr/channels:/nix/var/nix/profiles/per-user/root/channels
```

I appended this to my bash and zsh profiles via these one-liners:

```sh
$ echo 'export NIX_PATH=${NIX_PATH:+$NIX_PATH:}$HOME/.nix-defexpr/channels:/nix/var/nix/profiles/per-user/root/channels\n' >> ~/.bash_profile
$ echo 'export NIX_PATH=${NIX_PATH:+$NIX_PATH:}$HOME/.nix-defexpr/channels:/nix/var/nix/profiles/per-user/root/channels\n' >> ~/.zshenv 
```

I can confirm that rcerc's suggested path works. Is there any benefit in swapping it for your suggested one @Gerschtli, or do they both look equally sensible?
