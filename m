From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warpd: init at 1.3.2
Date: Fri, 15 Jul 2022 16:20:46 +0000
Message-ID: <181300.c1185698008@nixpkgs.nixlore.dev>
In-Reply-To: <181300@nixpkgs.nixlore.dev>
References: <181300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181300#issuecomment-1185698008
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> install -m644 warpd.1.gz /nix/store/js9s9sw7g0irhzn4i1a02gpglg29jxzy-warpd-1.3.2/share/man/man1/

For `install(1)`, the `-D` flags recursively creates directories for the target file you need to install. You need to patch [this bit](https://github.com/rvaiya/warpd/blob/master/Makefile#L63-L64) out. I recommend doing that with `substituteInPlace` in `postPatch`.
