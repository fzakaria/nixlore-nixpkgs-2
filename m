From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HIP: can't use GPU with official Tensorflow or PyTorch ROCM containers with Ryzen 5600G
Date: Mon, 26 Dec 2022 16:16:31 +0000
Message-ID: <207109.c1365271744@nixpkgs.nixlore.dev>
In-Reply-To: <207109@nixpkgs.nixlore.dev>
References: <207109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207109#issuecomment-1365271744
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with the following shell.nix (workaround of that issue)

```
{ pkgs ? import (builtins.fetchTarball "https://github.com/Madouura/nixpkgs/archive/f6d4e98b49a52fe564b832e20527b527fa2c90a6.tar.gz") {} }:
pkgs.mkShell {
  buildInputs = with pkgs; [
    python3Packages.torchWithRocm
  ];
}
```

Same problem of the container so far. But I returned to stable. I will try with the latest staging commit.
