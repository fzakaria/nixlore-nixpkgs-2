From: "athas" <athas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon RX 7900 XTX not supported
Date: Tue, 10 Jan 2023 19:47:26 +0000
Message-ID: <207552.c1377765501@nixpkgs.nixlore.dev>
In-Reply-To: <207552@nixpkgs.nixlore.dev>
References: <207552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207552#issuecomment-1377765501
X-GitHub-Login: athas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

K900 ***@***.***> writes:

> Don't overlay Mesa, just set `hardware.opengl.package = stagingNext.mesa.drivers`

That's what I think I am doing.  I have

```
let staging = import (builtins.fetchTarball "https://github.com/nixos/nixpkgs/tarball/staging") { config = config.nixpkgs.config; };
```

(I know I should pin this; just playing around now.)

Then I do


```
hardware.opengl.package = staging.mesa.drivers;
```

I don't use 'staging' for anything else.  When I initiate a
nixos-rebuild I am told it has to build 493 derivations, cindlug things
like 'bison', 'bash', 'texinfo', 'gcc', 'llvm', 'ed', etc.  This might
be as expected, but I think it will take me all night to see whether it works.
