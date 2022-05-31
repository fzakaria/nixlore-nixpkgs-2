From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/systems: rename examples.nix to all.nix, include alias
Date: Tue, 31 May 2022 19:16:27 +0000
Message-ID: <175341.c1142548762@nixpkgs.nixlore.dev>
In-Reply-To: <175341@nixpkgs.nixlore.dev>
References: <175341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175341#issuecomment-1142548762
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `pkgsCross` is a very convenient little shortcut and is way less verbose than `import pkgs.path { crossSystem = blah; }`

If I have understood correctly, the idea is `pkgsCross.foo` where `mkSystemFromString` accepts `foo`.  For example, `pkgsCross.aarch64-linux`.

Edit, in case this resolves confusion: the valid arguments to `mkSystemFromString` can be enumerated.  Writing an enumerator for them will be the first implementation step.

> (`pkgsCross.whatever.hello` can reuse the same nixpkgs evaluation, while `(import pkgs.path { crossSystem = "whatever"; }).hello` not so much)

It will still be `pkgsCross.whatever`; the change is in how `whatever` is interpreted.
