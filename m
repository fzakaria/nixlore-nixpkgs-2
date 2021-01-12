From: "hauleth" <hauleth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rebar3 build failing with erlangR23
Date: Tue, 12 Jan 2021 09:15:50 +0000
Message-ID: <104842.c758518966@nixpkgs.nixlore.dev>
In-Reply-To: <104842@nixpkgs.nixlore.dev>
References: <104842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104842#issuecomment-758518966
X-GitHub-Login: hauleth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada for now I provided a way to use Rebar3 version bundled with Mix (which makes the derivation impure). In your case you can now do:
```nix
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

  # temporary fix for elixir-lang/elixir#10517
  impureMixRebar = true;
}
```
