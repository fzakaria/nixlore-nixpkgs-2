From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebar3 build failing with erlangR23
Date: Tue, 12 Jan 2021 03:42:19 +0000
Message-ID: <104842.c758375279@nixpkgs.nixlore.dev>
In-Reply-To: <104842@nixpkgs.nixlore.dev>
References: <104842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104842#issuecomment-758375279
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hauleth I just tested, with your updated guide, the same thing happens if you use the following.
```
let
  mixOverlay = builtins.fetchGit {
    url = "https://github.com/hauleth/nix-elixir.git";
  };
  nixpkgs = import <nixpkgs> {
    overlays = [ (import mixOverlay) ];
  };
in nixpkgs.beam.packages.erlangR23.buildMix' {
  pname = "my-project";
  version = "1.2.3";
}
```
