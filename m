From: "duxovni" <duxovni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] binaryen: 102 -> 105; emscripten: 3.0.0 -> 3.1.10
Date: Tue, 17 May 2022 23:24:06 +0000
Message-ID: <172741.c1129413643@nixpkgs.nixlore.dev>
In-Reply-To: <172741@nixpkgs.nixlore.dev>
References: <172741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172741#issuecomment-1129413643
X-GitHub-Login: duxovni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, interesting. Looks like the error relates to https://github.com/emscripten-core/emscripten/blob/main/emcc.py#L2435-L2440 introduced in https://github.com/emscripten-core/emscripten/pull/15905 ; when libxml2's configure script tries to build a trivial C program with `emcc`, the linker gets sad because it can't find the symbol `__funcs_on_exit`, which seems to be because the build flags include `-nostdlib` and no replacement is provided? I'm not clear on whether the misconfiguration is in libxml2 or in emscripten, though.

[config.log](https://github.com/NixOS/nixpkgs/files/8712119/config.log)
