From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: autoPatchelfHook does not understand dlopen()
Date: Thu, 13 Apr 2023 18:39:26 +0000
Message-ID: <225963.c1507448659@nixpkgs.nixlore.dev>
In-Reply-To: <225963@nixpkgs.nixlore.dev>
References: <225963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225963#issuecomment-1507448659
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, apparently all you have to do is put `stdenv.cc.cc.libgcc` in the appropriate `depsFooBar` like this:

https://github.com/oxalica/rust-overlay/commit/c949d341f2b507857d589c48d1bd719896a2a224#diff-c56239498f0c3167f3944ccc77fa2658f9663761dc56c816775c8d1e6b00443eL48
