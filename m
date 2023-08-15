From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluffychat: 1.12.1 -> 1.13.0
Date: Tue, 15 Aug 2023 23:59:58 +0000
Message-ID: <249056.c1679777291@nixpkgs.nixlore.dev>
In-Reply-To: <249056@nixpkgs.nixlore.dev>
References: <249056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249056#issuecomment-1679777291
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need to strace it to see what library it tries to open. But as far as memory serves, it needs pulseaudio in the library path?

Wow it does the trick, setting `LD_LIBRARY_PATH` to `lib.makeLibraryPath [ mesa libdrm pulseaudio ]` makes it work.
