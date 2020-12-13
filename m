From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce -frandom-seed
Date: Sun, 13 Dec 2020 10:05:11 +0000
Message-ID: <102251.c743982369@nixpkgs.nixlore.dev>
In-Reply-To: <102251@nixpkgs.nixlore.dev>
References: <102251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102251#issuecomment-743982369
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the out path ends up in the random seed, which is stored along with the rest of the command line args:
```
strings /nix/store/89ircz9c1930mald5pqji1vb25ds1jsz-gcc-debug-9.3.0-powerpc64le-unknown-linux-gnu-lib/lib/libasan.so.5.0.0 | grep 2vbd2sf8mmkpv4z6fx4wd90qhka1hfdw
GNU C++11 9.3.0 -g -g -O2 -O2 -O2 -std=gnu++11 -fstack-protector-strong -fno-strict-overflow -fno-builtin -fno-exceptions -fno-rtti -fomit-frame-pointer -funwind-tables -fvisibility=hidden -fno-ipa-icf -fPIC -frandom-seed=2vbd2sf8mmkpv4z6fx4wd90qhka1hfdw-gcc-debug-9.3.0-powerpc64le-unknown-linux-gnu --param ssp-buffer-size=4
GNU C++11 9.3.0 -g -g -O2 -O2 -O2 -std=gnu++11 -fstack-protector-strong -fno-strict-overflow -fno-builtin -fno-exceptions -fno-rtti -fomit-frame-pointer -funwind-tables -fvisibility=hidden -fPIC -frandom-seed=2vbd2sf8mmkpv4z6fx4wd90qhka1hfdw-gcc-debug-9.3.0-powerpc64le-unknown-linux-gnu --param ssp-buffer-size=4
GNU C17 9.3.0 -g -g -O2 -O2 -O2 -fstack-protector-strong -fno-strict-overflow -fPIC -frandom-seed=2vbd2sf8mmkpv4z6fx4wd90qhka1hfdw-gcc-debug-9.3.0-powerpc64le-unknown-linux-gnu --param ssp-buffer-size=4
GNU C++11 9.3.0 -g -g -O2 -O2 -O2 -std=gnu++11 -fstack-protector-strong -fno-strict-overflow -fno-rtti -fno-exceptions -fPIC -frandom-seed=2vbd2sf8mmkpv4z6fx4wd90qhka1hfdw-gcc-debug-9.3.0-powerpc64le-unknown-linux-gnu --param ssp-buffer-size=4
```
