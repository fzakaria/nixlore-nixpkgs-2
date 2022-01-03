From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rgbds: 0.5.1 -> 0.5.2
Date: Mon, 03 Jan 2022 01:35:31 +0000
Message-ID: <149232.c1003827078@nixpkgs.nixlore.dev>
In-Reply-To: <149232@nixpkgs.nixlore.dev>
References: <149232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149232#issuecomment-1003827078
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to be the same problem as #19098. I added the following, and the derivation built on aarch64-darwin.

    NIX_CFLAGS_COMPILE = lib.optional stdenv.isDarwin "-fno-lto";
