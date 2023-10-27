From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter: Broken, Schema not found
Date: Fri, 27 Oct 2023 14:36:55 +0000
Message-ID: <255923.c1783027406@nixpkgs.nixlore.dev>
In-Reply-To: <255923@nixpkgs.nixlore.dev>
References: <255923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255923#issuecomment-1783027406
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a known issue with notebook v7.
https://github.com/jupyter/notebook/issues/6974

As a workaround, you can run it as a python library with the following commands.
```shell
nix-shell -p 'python3.withPackages (ps: with ps; [notebook])'
jupyter notebook
```
