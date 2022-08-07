From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvimpager: unbreak darwin
Date: Sun, 07 Aug 2022 04:01:29 +0000
Message-ID: <185500.rc939603382@nixpkgs.nixlore.dev>
In-Reply-To: <185500.r1064367408@nixpkgs.nixlore.dev>
References: <185500@nixpkgs.nixlore.dev> <185500.r1064367408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185500#discussion_r939603382
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nvimpager/default.nix b/pkgs/tools/misc/nvimpager/default.nix
> @@ -32,12 +32,16 @@ stdenv.mkDerivation rec {
>    checkInputs = [ lua51Packages.busted util-linux neovim ];

You need to add `script` for Darwin here too, `unixtools.script` will do that (see [here](https://github.com/NixOS/nixpkgs/blob/9c16fe5b873a2919ad324aeb75fa5aa8f5da0c2c/pkgs/top-level/unixtools.nix#L142)).

```suggestion
  checkInputs = [ lua51Packages.busted unixtools.script neovim ];
```
