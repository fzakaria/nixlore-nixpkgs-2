From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curlHTTP3: enable darwin build
Date: Thu, 03 Feb 2022 18:21:22 +0000
Message-ID: <158008.c1029272051@nixpkgs.nixlore.dev>
In-Reply-To: <158008@nixpkgs.nixlore.dev>
References: <158008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158008#issuecomment-1029272051
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that the ngtcp2 package unconditionally depends on jemalloc, which is currently broken on aarch64-darwin (#152056).  I've now pushed a commit that makes it optional and disabled it by default, since that appears to be the more common setup[1] [2]. It would also align with how Nixpkgs itself deals with jemalloc in the nghttp2 package[3].

[1]: https://packages.debian.org/sid/source/ngtcp2
[2]: https://github.com/curl/curl/blob/master/docs/HTTP3.md
[3]: https://github.com/NixOS/nixpkgs/blob/2536a4a2d887975d9bf16c1b41171b506ec16393/pkgs/development/libraries/nghttp2/default.nix#L10
