From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pleroma 2.5.1 crashes at startup
Date: Tue, 28 Mar 2023 10:19:49 +0000
Message-ID: <223518.c1486594403@nixpkgs.nixlore.dev>
In-Reply-To: <223518@nixpkgs.nixlore.dev>
References: <223518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223518#issuecomment-1486594403
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit confused by that one, there's likely a weird interaction happening between libxcrypt and your host system, but I can't pinpoint it.

The error message seems to point to something related with the [crypt](https://github.com/msantos/crypt) 1.0.0 -> 1.0.1 bump in https://github.com/NixOS/nixpkgs/pull/219304.

Libxcrypt seem to ship a different crypt ABI on NixOS-21.11 and NixOS-unstable: 1.1.0 for 11.11, 2.0.0 for unstable:

```
~/code-root/github.com/NixOS/nixpkgs (master*) » ll $(nix-build -A libxcrypt)/lib                                     ninjatrappeur@trantor
these 4 paths will be fetched (6.74 MiB download, 30.97 MiB unpacked):
  /nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33
  /nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224
  /nix/store/cnjwrrhnqn114jf5x0dwhx3jiaw6600d-libunistring-1.1
  /nix/store/dh0jscni558i609q1s299qlrdbdj9jxa-libidn2-2.3.2
copying path '/nix/store/cnjwrrhnqn114jf5x0dwhx3jiaw6600d-libunistring-1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/dh0jscni558i609q1s299qlrdbdj9jxa-libidn2-2.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/8xk4yl1r3n6kbyn05qhan7nbag7npymx-glibc-2.35-224' from 'https://cache.nixos.org'...
copying path '/nix/store/0bxlqaklbcjy1cn5xw03jd5kxn39jn0l-libxcrypt-4.4.33' from 'https://cache.nixos.org'...
total 124
-r-xr-xr-x 1 root root    963  1 janv.  1970 libcrypt.la
lrwxrwxrwx 1 root root     17  1 janv.  1970 libcrypt.so -> libcrypt.so.2.0.0
lrwxrwxrwx 1 root root     17  1 janv.  1970 libcrypt.so.2 -> libcrypt.so.2.0.0
-r-xr-xr-x 1 root root 116256  1 janv.  1970 libcrypt.so.2.0.0
dr-xr-xr-x 2 root root   4096  1 janv.  1970 pkgconfig
--------------------------------------------------------------------------------------------------------------------------------------------
~/code-root/github.com/NixOS/nixpkgs (master*) » git checkout nixos-21.11                                       130 ↵ ninjatrappeur@trantor
Mise à jour des fichiers: 100% (29218/29218), fait.
Basculement sur la branche 'nixos-21.11'
Votre branche est à jour avec 'origin/nixos-21.11'.
--------------------------------------------------------------------------------------------------------------------------------------------
~/code-root/github.com/NixOS/nixpkgs (nixos-21.11*) » ll $(nix-build -A libxcrypt)/lib                                ninjatrappeur@trantor
total 220
-r-xr-xr-x 1 root root    963  1 janv.  1970 libcrypt.la
lrwxrwxrwx 1 root root     17  1 janv.  1970 libcrypt.so -> libcrypt.so.1.1.0
lrwxrwxrwx 1 root root     17  1 janv.  1970 libcrypt.so.1 -> libcrypt.so.1.1.0
-r-xr-xr-x 1 root root 215104  1 janv.  1970 libcrypt.so.1.1.0
lrwxrwxrwx 1 root root     11  1 janv.  1970 libowcrypt.so -> libcrypt.so
lrwxrwxrwx 1 root root     13  1 janv.  1970 libowcrypt.so.1 -> libcrypt.so.1
lrwxrwxrwx 1 root root     11  1 janv.  1970 libxcrypt.so -> libcrypt.so
dr-xr-xr-x 2 root root   4096  1 janv.  1970 pkgconfig
```

My assumption here would be that libcrypto is somehow "leaking" somewhere through the NixOS closure and is in conflicts with the pleroma-provided one.

I'm not 100% sure about that. I'm gonna try to find somebody more knowledgeable around this libcrypto area to help.
