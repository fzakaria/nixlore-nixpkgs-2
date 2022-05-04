From: "emacsomancer" <emacsomancer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Nix packages installed on Guix System fail to launch with an error referencing `GLIBC_PRIVATE`
Date: Wed, 04 May 2022 00:53:19 +0000
Message-ID: <171050.c1116839621@nixpkgs.nixlore.dev>
In-Reply-To: <171050@nixpkgs.nixlore.dev>
References: <171050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171050#issuecomment-1116839621
X-GitHub-Login: emacsomancer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running `env LD_PRELOAD=/nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/librt.so.1 gargoyle` gets gargoyle to start up correctly.

The same trick doesn't seem to work for `deadd-notification-center`, e.g. `env LD_PRELOAD=/nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/librt.so.1 deadd-notification-center` results in a different error: 
````
/bin/sh: symbol lookup error: /nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/librt.so.1: undefined symbol: __libc_unwind_link_get, version GLIBC_PRIVATE
locale: symbol lookup error: /nix/store/ayrsyv7npr0lcbann4k9lxr19x813f0z-glibc-2.34-115/lib/librt.so.1: undefined symbol: __libc_unwind_link_get, version GLIBC_PRIVATE
````
