From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: disable rbac tests
Date: Sun, 12 Dec 2021 04:22:19 +0000
Message-ID: <150359.c991832793@nixpkgs.nixlore.dev>
In-Reply-To: <150359@nixpkgs.nixlore.dev>
References: <150359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150359#issuecomment-991832793
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking:  should be doable in https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/make-test-python.nix#L9 as
```patch
-makeTest (if pkgs.lib.isFunction f then f (args // { inherit pkgs; inherit (pkgs) lib; }) else f)
+let test = (if pkgs.lib.isFunction f then f (args // { inherit pkgs; inherit (pkgs) lib; }) else f);
+in makeTest (pkgs.lib.recursiveUpdate { meta.timeout = <default>; } test)
```
