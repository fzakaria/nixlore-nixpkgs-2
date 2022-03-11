From: "yotam-arnac" <yotam-arnac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error building aarch64-unknown-linux-musl-binutils deriviation on Darwin aarch64
Date: Fri, 11 Mar 2022 20:16:42 +0000
Message-ID: <163684.c1065478399@nixpkgs.nixlore.dev>
In-Reply-To: <163684@nixpkgs.nixlore.dev>
References: <163684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163684#issuecomment-1065478399
X-GitHub-Login: yotam-arnac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another issue, which I think is related, is when I add bzip2 to my `buildInputs`, I get the following error from nix-shell:
```console
build input /nix/store/cdk3qmyjizs4gz7ba5g9238vycp0q8kl-bzip2-1.0.6.0.2-bin does not exist
```

The `default.nix` file I used to produce the bzip2 error:
```nix

{ pkgs ? import (fetchTarball "https://releases.nixos.org/nixpkgs/nixpkgs-22.05pre358993.3e644bd6248/nixexprs.tar.xz") {}}:
with pkgs;

mkShell {
    buildInputs = [bzip2];
}
```
