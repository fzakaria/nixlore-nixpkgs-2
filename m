From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: C compiler doesn't find xmmintrin.h on aarch64 when compiling haskellPackages.crc32c
Date: Fri, 07 May 2021 12:48:38 +0000
Message-ID: <122014.c834348898@nixpkgs.nixlore.dev>
In-Reply-To: <122014@nixpkgs.nixlore.dev>
References: <122014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122014#issuecomment-834348898
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another 1-liner fix would be to patch the single use of `HAVE_MM_PREFETCH` to guard it like the author has with `HAVE_SSE42`:

https://github.com/leptonyu/crc32c/blob/0e9e5559553b5cae8d71e0bec4fd8bc22a86f2c1/include/crc32c_sse42.h#L20
