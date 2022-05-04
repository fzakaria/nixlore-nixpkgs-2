From: "emacsomancer" <emacsomancer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Nix packages installed on Guix System fail to launch with an error referencing `GLIBC_PRIVATE`
Date: Wed, 04 May 2022 01:06:15 +0000
Message-ID: <171050.c1116844453@nixpkgs.nixlore.dev>
In-Reply-To: <171050@nixpkgs.nixlore.dev>
References: <171050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171050#issuecomment-1116844453
X-GitHub-Login: emacsomancer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I try ` env LD_PRELOAD=/nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/lib.so.6 gargoyle`, I get:

````
ERROR: ld.so: object '/nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/lib.so.6' from LD_PRELOAD cannot be preloaded (cannot open shared object file): ignored.
gargoyle: /nix/store/6w8g7njm4mck5dmjxws0z1xnrxvl81xa-glibc-2.34-115/lib/libpthread.so.0: version `GLIBC_PRIVATE' not found (required by /gnu/store/5h2w4qi9hk1qzzgi1w83220ydslinr4s-glibc-2.33/lib/librt.so.1)
````

At least gargoyle works with preloading `librt`.
