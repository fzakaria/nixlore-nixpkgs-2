From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't allow user paths in `linkFarm`
Date: Sun, 15 May 2022 17:20:18 +0000
Message-ID: <172569.c1126982050@nixpkgs.nixlore.dev>
In-Reply-To: <172569@nixpkgs.nixlore.dev>
References: <172569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172569#issuecomment-1126982050
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't think enough before closing this and opening https://github.com/NixOS/nixpkgs/pull/173059. The other patch doesn't work with this (but this PR does):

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

Thanks @7c6f434c and @pennae for the review.
