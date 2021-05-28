From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] source combinators: extend, trace, cutAt, focusAt and more
Date: Fri, 28 May 2021 17:29:21 +0000
Message-ID: <112083.c850565362@nixpkgs.nixlore.dev>
In-Reply-To: <112083@nixpkgs.nixlore.dev>
References: <112083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112083#issuecomment-850565362
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could use it in a flake as

```nix
  inputs.source-combinators.url = "github:hercules-ci/nixpkgs/source-combinators";

  outputs = { self, nixpkgs, source-combinators }:
  let
    inherit (source-combinators.lib) sources;
  in
    { foo = f sources.extend; # etc, etc
```

in doing so, you can provide feedback and validate the new interface.

Or quick and dirty, non-reproducible, without flakes:

```nix
let
  inherit (import (builtins.fetchTarball "https://github.com/hercules-ci/nixpkgs/archive/refs/heads/source-combinators.tar.gz" + "/lib")) sources
in
  sources.extend # etc, etc
```
