From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport staging-21.11] pipewire: make valgrind an optional dependency
Date: Thu, 27 Jan 2022 16:20:45 +0000
Message-ID: <151164.c1023400657@nixpkgs.nixlore.dev>
In-Reply-To: <151164@nixpkgs.nixlore.dev>
References: <151164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151164#issuecomment-1023400657
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK the only case where this would break setups is if people have a nixpkgs channel that does not have any references to the dependencies listed? Which really should not be the case on stable. Later updates that add dependencies have stopped using the `? null` convention so backporting those would require manually adding the fallbacks or result in the derivation becoming inconsistent wrt dependencies.
