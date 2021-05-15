From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pnpm
Date: Sat, 15 May 2021 10:36:43 +0000
Message-ID: <122135.c841637370@nixpkgs.nixlore.dev>
In-Reply-To: <122135@nixpkgs.nixlore.dev>
References: <122135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122135#issuecomment-841637370
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nodePackages.pnpm` does put it in `PATH`
```
λ pnpm -v
zsh: command not found: pnpm
λ cat ./shell.nix
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = with pkgs; [ nodejs-slim-16_x nodePackages.pnpm ];
}
λ nix-shell --pure

[nix-shell:~/sample]$ node -v
v16.0.0

[nix-shell:~/sample]$ npm -v
npm: command not found

[nix-shell:~/sample]$ pnpm -v
6.2.1
```
