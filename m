From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dvorak keymap test fails
Date: Fri, 23 Dec 2022 14:05:34 +0000
Message-ID: <207181.c1363980215@nixpkgs.nixlore.dev>
In-Reply-To: <207181@nixpkgs.nixlore.dev>
References: <207181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207181#issuecomment-1363980215
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to reproduce it via the following (mainly for myself as a reference when switching locations) and didn't get a single failure after several runs:

```nix
let
  origTest = (import nixos/tests/keymap.nix {}).dvorak;
in builtins.genList (num: origTest.hostPkgs.stdenv.mkDerivation {
  name = "${origTest.name}-${toString num}";
  buildCommand = ''
    mkdir -p $out
    LOGFILE=/dev/null ${origTest.driver}/bin/nixos-test-driver -o $out
  '';
}) 100
```

I'm guessing that the build nodes were on high load, so need to employ a different strategy...
