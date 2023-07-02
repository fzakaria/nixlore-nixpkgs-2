From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nextcloud25: use openssl 1.1 as a PHP extension to fix RC4 encryption
Date: Sun, 02 Jul 2023 19:16:06 +0000
Message-ID: <198470.c1616778998@nixpkgs.nixlore.dev>
In-Reply-To: <198470@nixpkgs.nixlore.dev>
References: <198470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198470#issuecomment-1616778998
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to upgrade from NixOS 22.11 to 23.05 with Nextcloud installed.

I get the output:
```
error: Package ‘openssl-1.1.1u’ in /nix/store/51p9r89zh93piqkmr18h4m7mkf10a1sg-nixos-23.05/nixos/pkgs/development/libraries/openssl/default.nix:210 is marked as insecure, refusing to evaluate.


       Known issues:
        - OpenSSL 1.1 is reaching its end of life on 2023/09/11 and cannot be supported through the NixOS 23.05 release cycle. https://www.openssl.org/blog/blog/2023/03/28/1.1.1-EOL/
```
Unfortunately there is no mention at all of Nextcloud, even though it seems to be the problem.

I only found it with an invocation from https://github.com/NixOS/nixpkgs/issues/210452#issuecomment-1616777726
```sh
cd /etc/nixos
NIXPKGS_ALLOW_INSECURE=1 nix-instantiate --strict "<nixpkgs/nixos>" -A system
```
which prints:
```
trace: warning: You're using PHP's openssl extension built against OpenSSL 1.1 for Nextcloud.
This is only necessary if you're using Nextcloud's server-side encryption.
Please keep in mind that it's using the broken RC4 cipher.

If you don't use that feature, you can switch to OpenSSL 3 and get
rid of this warning by declaring

  services.nextcloud.enableBrokenCiphersForSSE = false;

If you need to use server-side encryption you can ignore this warning.
Otherwise you'd have to disable server-side encryption first in order
to be able to safely disable this option and get rid of this warning.
See <https://docs.nextcloud.com/server/latest/admin_manual/configuration_files/encryption_configuration.html#disabling-encryption> on how to achieve this.

For more context, here is the implementing pull request: https://github.com/NixOS/nixpkgs/pull/198470
```
It would be good if `nixos-rebuild boot` could be convinced to output a better error message / produce this warning, vs leaving the user in the dark on _which_ package depends on old OpenSSL.
