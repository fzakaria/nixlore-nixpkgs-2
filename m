From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: C compiler doesn't find xmmintrin.h on aarch64 when compiling haskellPackages.crc32c
Date: Fri, 07 May 2021 12:15:41 +0000
Message-ID: <122014.c834321871@nixpkgs.nixlore.dev>
In-Reply-To: <122014@nixpkgs.nixlore.dev>
References: <122014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122014#issuecomment-834321871
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, it does appear that `crc32c` supports ARM, so it should work, in theory. The only mention of `xmmintrin.h` is in that `crc32c_prefetch.h` file here:

https://github.com/leptonyu/crc32c/blob/0e9e5559553b5cae8d71e0bec4fd8bc22a86f2c1/include/crc32c_prefetch.h#L18

So if you could figure out why it's trying to include that file (and why `HAVE_MM_PREFETCH` is defined) you could probably get it working on `aarch64-linux`.

ref:

https://github.com/leptonyu/crc32c/blob/0e9e5559553b5cae8d71e0bec4fd8bc22a86f2c1/crc32c_config.h#L15
https://github.com/leptonyu/crc32c/blob/master/include/crc32c_arm64_linux_check.h
https://github.com/leptonyu/crc32c/blob/master/include/crc32c_arm64.h

Here is the bit of Cabal that seems relevant:

https://github.com/leptonyu/crc32c/blob/0e9e5559553b5cae8d71e0bec4fd8bc22a86f2c1/crc32c.cabal#L55

Are you trying to cross-compile this package, by any chance?
