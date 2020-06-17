From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: add CoreFoundation and Security frameworks for cgo on darwin
Date: Wed, 17 Jun 2020 07:08:56 +0000
Message-ID: <90592.c645194611@nixpkgs.nixlore.dev>
In-Reply-To: <90592@nixpkgs.nixlore.dev>
References: <90592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90592#issuecomment-645194611
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We already do in `go`:

```
depsTargetTargetPropagated = optionals stdenv.isDarwin [ Security Foundation ];
```

This means in a `nix-shell` there will be both frameworks presents.
Does go pickup our `NIX_LDFLAGS`/`NIX_CFLAGS_COMPILE`?
If not rather than wrapping the go compiler we could add a build support hook in go that also sets `CGO_CFLAGS` and `CGO_LDFLAGS`. All our C/C++ build infrastructure is build around nix-shell's hence we should stick for that with golang too. There things like `pkg-config` that also only work meaningful with nix-shell.
The problem of hard-coding is that it makes the go compiler inflexible. For instance it would include darwin frameworks even if you want no frameworks or frameworks for a different platform.
