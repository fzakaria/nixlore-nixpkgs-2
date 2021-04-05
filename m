From: "karthikiyengar" <karthikiyengar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.recoll: init
Date: Mon, 05 Apr 2021 11:33:58 +0000
Message-ID: <118574.c813350481@nixpkgs.nixlore.dev>
In-Reply-To: <118574@nixpkgs.nixlore.dev>
References: <118574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118574#issuecomment-813350481
X-GitHub-Login: karthikiyengar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for such a quick PR. Python isn't my primary language and the implementation details are a bit unclear to me, but sure, I can sign up and figure things out along the way :-)

I tested it out with a `shell.nix` and it seems to work fine.
```
let
  pkgs = import <nixpkgs> {};
in pkgs.mkShell {
  buildInputs = [
    pkgs.python3
    (pkgs.libsForQt5.callPackage ./pkgs/applications/search/recoll {})
  ];
}
```
