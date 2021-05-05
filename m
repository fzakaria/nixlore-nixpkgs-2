From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tnat64: init at 0.05
Date: Wed, 05 May 2021 10:01:34 +0000
Message-ID: <121714.c832566799@nixpkgs.nixlore.dev>
In-Reply-To: <121714@nixpkgs.nixlore.dev>
References: <121714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121714#issuecomment-832566799
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, now that i think about it I'm not sure it will work on darwin.
This program is hooking libc functions via the `ld.so` preloading mechanism (`LD_PRELOAD`), but darwin doesn't use `ld.so`. It seems there is a `DYLD_INSERT_LIBRARIES` that should do the same job, though.

@OPNA2608 are you avaiable for more testing? It'll try to patch it a bit before marking this broken.
