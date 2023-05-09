From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix NSS name service (libnss_8.so) is incompatible with Debian/Ubuntu
Date: Tue, 09 May 2023 10:41:42 +0000
Message-ID: <229486.c1539930416@nixpkgs.nixlore.dev>
In-Reply-To: <229486@nixpkgs.nixlore.dev>
References: <229486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229486#issuecomment-1539930416
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't fully dig into the responses, but if nscd is also not able to use the host NSS modules, it looks like there's some misconfiguration on the host.

glibc code falls back to trying to resolve locally (but can't for nix-built binaries), which might be why your `/usr/bin/getent` might work, but the nix-built `getent` does not.

Please make sure your nscd can properly read `/etc/nsswitch.conf`, and the nss modules specified in there are reachable via a dlopen of `libnss_$name.so` (so in one of the rpaths, or `LD_LIBRARY_PATH` - you should see what's going on by strace-ing `nscd`.
