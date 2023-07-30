From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] setup-hooks/strip: print strip stderr if command fails
Date: Sun, 30 Jul 2023 17:57:48 +0000
Message-ID: <244400.c1657231099@nixpkgs.nixlore.dev>
In-Reply-To: <244400@nixpkgs.nixlore.dev>
References: <244400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244400#issuecomment-1657231099
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat noticed seemingly related failures on `staging-next`: https://hydra.nixos.org/log/ssd7k0nhyc4pnvyffphs4l4i1c5031qc-libsmbios-2.4.3.drv and https://hydra.nixos.org/build/229681745/nixlog/2

The failures is:

```
$ nix build -f. libsmbios -L
...
gzipping man pages under /nix/store/zg67ja6p7ix78rxnv5zawgdk3g7zkk67-libsmbios-2.4.3/share/man/
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
...
moving /nix/store/zg67ja6p7ix78rxnv5zawgdk3g7zkk67-libsmbios-2.4.3/sbin/* to /nix/store/zg67ja6p7ix78rxnv5zawgdk3g7zkk67-libsmbios-2.4.3/bin
...
mktemp: failed to create file via template 'striperr.XXXXXX': No such file or directory
```

As if something removed `TMP` or current working directory from under current process.
