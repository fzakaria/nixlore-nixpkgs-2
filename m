From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PCSX2 GUI functions poorly on Sway
Date: Mon, 14 Dec 2020 08:37:01 +0000
Message-ID: <104850.c744275782@nixpkgs.nixlore.dev>
In-Reply-To: <104850@nixpkgs.nixlore.dev>
References: <104850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104850#issuecomment-744275782
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My reasoning is the following:
There is no 64 bit Nix derivation. Our “64bit” version is just the normal derivation without any constraint. This does mean it is the same architecture as the underlying OS. In this case it is x86 with or without the 64bit extension. So on a 32bit system `pcsx2_64` wont install a 64bit pcsx2 but rather a 32bit one.

On the other side `pcsx_32bit` is forced to i686 and will always be built for this architecture.

Further the constraint free package is the one to stay. If we name the default package `pcsx_64` it will go away once it is ready, which implies that we either need to add an alias or remove it which breaks stuff. On the other hand `pcsx_32bit` might be valuable for people and could stay for a while.
