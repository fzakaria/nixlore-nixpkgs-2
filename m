From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: unbreak on darwin
Date: Sun, 15 Jan 2023 14:44:50 +0000
Message-ID: <210894.c1383168769@nixpkgs.nixlore.dev>
In-Reply-To: <210894@nixpkgs.nixlore.dev>
References: <210894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210894#issuecomment-1383168769
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops, totally forgot x86_64-darwin uses a different SDK by default. However, calling it with `darwin.apple_sdk_11_0.callPackage` somehow does not make a difference: It still tries to use `/nix/store/dm35436lwr5dyk6izqpjrhv6w5gx9gxx-Libsystem-1238.60.2` which is the same as regular `callPackage`?  
That shouldn't happen. It should be Libsystem 1292.50.1 on the newer SDK.

Opened a bug report above.
