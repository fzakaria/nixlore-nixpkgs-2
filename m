From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashlink: init at 1.11
Date: Thu, 18 Mar 2021 14:41:57 +0000
Message-ID: <116321.c801984829@nixpkgs.nixlore.dev>
In-Reply-To: <116321@nixpkgs.nixlore.dev>
References: <116321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116321#issuecomment-801984829
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 Since you seem to be knowledgeable, do you happen to know why this set up doesn't seem to be able to find SDL2 at runtime? [HeapsIO/heaps#939](https://github.com/HeapsIO/heaps/issues/939)

I think it tries to load the libraries dynamically somewhere which does not work on Ubuntu or NixOS by default. I couldn't find the point where that happens in code though.

Might be https://github.com/HeapsIO/heaps/blob/master/tools/mikktspace/Makefile#L11.

I think this would point in nixos to some building directory or is relative and in the store that is broken.

Edit:
Not sure if it is the right repo but try to point ``$HASHLINK`` to ``"${placeholder "out"}/lib"`` and ``$HASHLINK`` to ``"${placeholder "out"}/include"``.
