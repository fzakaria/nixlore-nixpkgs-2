From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] binutils-unwrapped: install gcc LTO plugin
Date: Sat, 03 Sep 2022 20:00:16 +0000
Message-ID: <188544.c1236190574@nixpkgs.nixlore.dev>
In-Reply-To: <188544@nixpkgs.nixlore.dev>
References: <188544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188544#issuecomment-1236190574
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 I switched to runtime detection of a plugin and switched to plugin injection at binutils-wrapper site. PTAL.

CAVEAT: I created only a subset of binutils wrappers: `ld`, `ar` and `strip`. If that is the way to go we will need to wrap virtually every binary: `ranlib`, `nm`, `addr2line` and probably a ten more.

I find the result quite messy :)

1. Is it laid out you would expect? Or I misinterpreted it? If it's ok I'll send the patch upstream and wrap the rest of binutils.
2. Can you elaborate a bit why you are against injecting the plugin at `binutils` build time?
