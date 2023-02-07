From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] services.openssh: rename several settings
Date: Tue, 07 Feb 2023 11:47:03 +0000
Message-ID: <211991.c1420643419@nixpkgs.nixlore.dev>
In-Reply-To: <211991@nixpkgs.nixlore.dev>
References: <211991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211991#issuecomment-1420643419
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks initrd ssh.

```
error: attribute 'ciphers' missing

       at /home/systems/nixpkgs/nixos/modules/system/boot/initrd-ssh.nix:132:38:

          131|       KexAlgorithms ${concatStringsSep "," sshdCfg.kexAlgorithms}
          132|       Ciphers ${concatStringsSep "," sshdCfg.ciphers}
             |                                      ^
          133|       MACs ${concatStringsSep "," sshdCfg.macs}
       Did you mean cyphers?
```

Looks like it's because of a typo in the parameter renaming/release notes - cyphers instead of ciphers.
