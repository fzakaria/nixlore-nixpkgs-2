From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Is there a neat way of using gitIgnoreSource with haskellPackages.developPackage
Date: Sat, 07 Nov 2020 08:19:33 +0000
Message-ID: <103062.c723417243@nixpkgs.nixlore.dev>
In-Reply-To: <103062@nixpkgs.nixlore.dev>
References: <103062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103062#issuecomment-723417243
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit better, neat enough for me to close the issue :)

```nix
let
  root = ./.;
in haskellPackages.developPackage {
  name = builtins.baseNameOf root;
  root = pkgs.nix-gitignore.gitignoreSource [ ] root;
}
```
