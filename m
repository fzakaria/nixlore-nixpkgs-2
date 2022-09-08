From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nativeBuildInputs do not work
Date: Thu, 08 Sep 2022 16:08:03 +0000
Message-ID: <190289.c1240924549@nixpkgs.nixlore.dev>
In-Reply-To: <190289@nixpkgs.nixlore.dev>
References: <190289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190289#issuecomment-1240924549
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for splicing to work `callPackage` has to be used

the following works

```nix
let
  pkgs = (import ./. { crossSystem.system = "aarch64-linux"; });
in

pkgs.callPackage
  ({ runCommand, jq }:
    runCommand "test" { nativeBuildInputs = [ jq ]; } "jq > $out"
  )
{ }
```
