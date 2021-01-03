From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-setup: free() Invalid Pointer
Date: Sun, 03 Jan 2021 12:46:44 +0000
Message-ID: <108262.c753611972@nixpkgs.nixlore.dev>
In-Reply-To: <108262@nixpkgs.nixlore.dev>
References: <108262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108262#issuecomment-753611972
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like it fails to load an extension and at some point, in glibc or numactl, tries to free memory that isn't freeable. It never seems to reach any actual PHP code execution.

@talyz AFAIU `php_load_shlib()` does an `dlopen` from the active `libc` (`glibc` in our case) which seems to break. I don't understand why though.

@Thunderbottom so, this  is a fairly weird problem we haven't encountered yet, so I'd ask for some patience until we figured out the problem itself. To investigate the issue, I'd have some follow-up questions:

* Is the config you've pasted above *everything* that's needed to reproduce the issue? In other words, you don't have any other overlays (e.g. in `~/.config/nixpkgs`)? Unfortunately I cannot reproduce this.
* I just fetched the same store-path from the rev you pasted above for php 7.3 and I cannot reproduce the issue. To make sure that we have the exact same thing running, can you please paste the hashes of the store-paths? Mine look like this:
  ```
  $ nix-store -q --hash /nix/store/6g0pahbisdd1jg26y5ixm3ywc04qrx4w-php-with-extensions-7.3.24
  sha256:0kzkziw9xca7a03libnai2m766y167bh61s6dmmassbjyvx533m0
  $ nix-store -q --hash $(dirname $(dirname $(readlink -f /nix/store/6g0pahbisdd1jg26y5ixm3ywc04qrx4w-php-with-extensions-7.3.24/bin/.php-wrapped)))
  sha256:04hc8xmn0b267a3h062dg4w9af3fx488644ndx2jbvr8g2zn221k
  ```
* Can you please share a gist with the output of `php -i` (even if this breaks as well)?
* Do you have any additional `php.ini` (IIRC stuff in e.g. `/etc/php.ini` or `/etc/php.d/*` will be always loaded as well).
