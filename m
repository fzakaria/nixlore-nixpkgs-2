From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Mon, 24 Aug 2020 11:27:22 +0000
Message-ID: <95536.c679070777@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-679070777
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this not already covered in a more precise way by doing:

```
nix-build $(nix eval --raw --impure --expr '((import ./. {}).drvPath)') 
```

You can than upload the derivation path instead of inputDerivation.
You can even do:

```
$ nix-shell $(nix eval --raw --impure --expr '((import ./. {}).drvPath)') 
```

or

```
$ nix-build $(nix eval --raw --impure --expr '((import ./. {}).drvPath)') 
$ nix-shell ./result
$ echo ./result | cachix push $name
```
