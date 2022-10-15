From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utillinux: drop alias, don't throw
Date: Sat, 15 Oct 2022 10:12:37 +0000
Message-ID: <192870.c1279712385@nixpkgs.nixlore.dev>
In-Reply-To: <192870@nixpkgs.nixlore.dev>
References: <192870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192870#issuecomment-1279712385
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `node2nix` has to ignore aliases, it may retrieve a set of deprecated attributes as follows:

```
lib.mapAttrs (_: _: null) (import ./pkgs/top-level/aliases.nix lib pkgs pkgs)
```

We should expose this attrset in Nixpkgs itself, but third party repos may want to polyfill that with an expression like the above.
