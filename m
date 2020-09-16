From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.ssh.hostKeys expects hostkey on target machine
Date: Wed, 16 Sep 2020 17:27:22 +0000
Message-ID: <98100.c693550081@nixpkgs.nixlore.dev>
In-Reply-To: <98100@nixpkgs.nixlore.dev>
References: <98100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98100#issuecomment-693550081
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think if you use `"${/path/to/key}"` rather than `/path/to/key` it should work, with the caveat that the private key will end up in the Nix store of your build machine.

I'm trying this like so

```
        ssh = {
          enable = true;
          hostKeys = [
            "${../../secrets/machines + "/${config.networking.hostName}/initrd/ssh_host_ed25519_key"}"
          ];
        };
```

Results in

```
error: the string '/nix/store/jklw3mamg7maxyq0dp0650bbqhbi7zs5-ssh_host_ed25519_key' is not allowed to refer to a store path (such as '/nix/store/jklw3mamg7maxyq0dp0650bbqhbi7zs5-ssh_host_ed25519_key'), at /nix/store/02z7a8c44cmz7bf07ccxyx3v4finmszh-nixpkgs-src/nixos/modules/system/boot/initrd-ssh.nix:206:27
```
