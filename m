From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: BindMount certificate paths
Date: Mon, 17 Apr 2023 19:13:41 +0000
Message-ID: <206719.c1511946162@nixpkgs.nixlore.dev>
In-Reply-To: <206719@nixpkgs.nixlore.dev>
References: <206719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206719#issuecomment-1511946162
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting some eval warnings when running the test. Especially the second one sounds serious?

```
$ nix build -L .#nixosTests.kanidm
trace: warning: Module argument `nodes.server.config` is deprecated. Use `nodes.server` instead.
trace: warning: lib.strings.hasPrefix: The first argument (/nix/store/dkj5swbca24xy5chy1w30y7q3x87m92j-source/nixos/tests/common/acme/server) is a path value, but only strings are supported.
    There is almost certainly a bug in the calling code, since this function always returns `false` in such a case.
    This function also copies the path to the Nix store, which may not be what you want.
    This behavior is deprecated and will throw an error in the future.
```
