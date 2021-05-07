From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: C compiler doesn't find xmmintrin.h on aarch64 when compiling haskellPackages.crc32c
Date: Fri, 07 May 2021 12:44:43 +0000
Message-ID: <122014.c834345376@nixpkgs.nixlore.dev>
In-Reply-To: <122014@nixpkgs.nixlore.dev>
References: <122014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122014#issuecomment-834345376
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it may be easiest to just patch the `crc32c_config.h` file for now and open an upstream issue in the hopes that they figure the config header out with some preprocessor cursed-ness.

Do note, however, that there are 2 `crc32c_config.h` files and the one used by `crc32c_prefetch.h` is the one in the `crc32c/include/crc32c` subdirectory:

https://github.com/leptonyu/crc32c/blob/0e9e5559553b5cae8d71e0bec4fd8bc22a86f2c1/include/crc32c_prefetch.h#L11

(Personally I think I've seen enough that I would probably not use this library, as checksums are often quite important and this library does not seem well-organized or well-tested.)
