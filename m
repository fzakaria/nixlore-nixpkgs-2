From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] pypy{27,38,39}: 7.3.9 -> 7.3.11
Date: Fri, 06 Jan 2023 18:16:45 +0000
Message-ID: <209100.c1373977535@nixpkgs.nixlore.dev>
In-Reply-To: <209100@nixpkgs.nixlore.dev>
References: <209100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209100#issuecomment-1373977535
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CC @risicle can you test `aarch64-darwin`?

I can test aarch64-linux (building now) and x86_64 darwin.

> This is just for bootstrapping purposes though. It will generate a new compiled version build from our own toolchain. It is similar with what we already do with OpenJDK and a few other things (almost sure that even our `stdenv` is bootstrapped from a binary blob, but I am not 100% sure).

Tangentially...

I initially looked into how we could extend the [`sourceProvenance` system](https://nixos.org/manual/nixpkgs/unstable/#sec-meta-sourceProvenance) to be able to handle these cases, but thought I would leave it until interest gathered for it. (For the time being I decided to leave such "bootstrapping" binaries unmarked so that people wanting to run `allowNonSource = false` systems wouldn't be locked out because of these)

Would welcome further thinking there - I'm sure there's a clever solution lurking.
