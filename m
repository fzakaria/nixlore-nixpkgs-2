From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deno: 1.23.4 -> 1.25.1
Date: Fri, 22 Jul 2022 08:42:12 +0000
Message-ID: <182311.c1192331404@nixpkgs.nixlore.dev>
In-Reply-To: <182311@nixpkgs.nixlore.dev>
References: <182311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182311#issuecomment-1192331404
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who needs working deno on darwin (while we're trying to fix things) you can do something like below to get deno @ 1.23.3 before tcc was added as a requirement

```
let
  # parent commit of update to 1.23.4
  pkgs = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/e703a434b7210164d8042585509b6e87eb3fadb6.tar.gz";
  }) {};
  # deno 1.23.3 before the introduction of tcc
  myPkg = pkgs.deno;
in
```

cc: @aiotter
