From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/trivial: add `on`
Date: Wed, 08 Mar 2023 13:39:30 +0000
Message-ID: <219742.c1460169327@nixpkgs.nixlore.dev>
In-Reply-To: <219742@nixpkgs.nixlore.dev>
References: <219742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219742#issuecomment-1460169327
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added an example, here are a few more examples that can be simplified up using `lib.on`:

https://github.com/NixOS/nixpkgs/blob/c707238dc262923da5a53a5a11914117caac07a2/nixos/modules/services/mail/postgrey.nix#L10

```patch
- either (submodule unixSocket) (submodule inetSocket)
+ on either submodule unixSocket inetSocket
```

https://github.com/NixOS/nixpkgs/blob/c707238dc262923da5a53a5a11914117caac07a2/pkgs/development/tools/poetry2nix/poetry2nix/pep508.nix#L166-L169

```patch
- lib.versionOlder (unmarshal x) (unmarshal y)
+ lib.on lib.versionOlder unmarshal x y
- lib.versionAtLeast (unmarshal x) (unmarshal y)
+ lib.on lib.versionAtLeast unmarshal x y
```
