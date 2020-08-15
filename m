From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: fix build on Darwin
Date: Sat, 15 Aug 2020 11:07:07 +0000
Message-ID: <95364.c674383438@nixpkgs.nixlore.dev>
In-Reply-To: <95364@nixpkgs.nixlore.dev>
References: <95364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95364#issuecomment-674383438
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, I see why. The linker succeeds but the `SONAME` from the shared library file is `libluv.so.1` so it fails at load time since it's not present on the rpath. The `luv.so` library doesn't have a `SONAME` and the resulting `nvim` binary has the absolute path. Thanks for checking, sorry for the derail.

Wow, I learned something new today ... was mystified as to what was happening 😅
