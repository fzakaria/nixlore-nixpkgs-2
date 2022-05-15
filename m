From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix string context lost in `linkFarm`
Date: Sun, 15 May 2022 19:38:56 +0000
Message-ID: <173059.c1127008840@nixpkgs.nixlore.dev>
In-Reply-To: <173059@nixpkgs.nixlore.dev>
References: <173059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173059#issuecomment-1127008840
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae's patch is enough to make this work:

```nix
let
  pkgs = import ./. { };
  whatever = pkgs.runCommand "whatever" {} ''
    mkdir -p $out; touch "$out/a b"
  '';
in

pkgs.linkFarm "test" [
  { name = "foo"; path = "${whatever}/a b"; }
]
```
