From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mongodb-4_2: 4.2.19 -> 4.2.24
Date: Sun, 19 Mar 2023 17:52:19 +0000
Message-ID: <222045.r1347541561@nixpkgs.nixlore.dev>
In-Reply-To: <222045@nixpkgs.nixlore.dev>
References: <222045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222045#pullrequestreview-1347541561
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 222045` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- mongodb-4_2
```
Compiling build/nixos/mongo/scripting/mozjs/objectwrapper.o
<built-in>:1:10: fatal error: 'js-config.h' file not found
#include "js-config.h"
         ^~~~~~~~~~~~~
```
This error existed before though. You can probably remove the Darwin patch and make `meta.broken = stdenv.isDarwin;`
