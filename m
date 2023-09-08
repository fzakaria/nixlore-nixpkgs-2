From: "Giraffe1966" <Giraffe1966@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: init at 1.5.4
Date: Fri, 08 Sep 2023 23:06:25 +0000
Message-ID: <251795.c1712320359@nixpkgs.nixlore.dev>
In-Reply-To: <251795@nixpkgs.nixlore.dev>
References: <251795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251795#issuecomment-1712320359
X-GitHub-Login: Giraffe1966
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mfrw  You might be able to use the [`wrapProgram`](https://nixos.org/manual/nixpkgs/stable/#fun-wrapProgram) to allow vinegar to find wine. If I understand correctly, it works by creating a wrapper that calls the program with environment variables and arguments that can be configured by arguments to `wrapProgram`. This would then allow one to call vinegar with a `PATH` variable that includes wine.

Something like this may work (or it might not since I haven't tested it):
```nix
{
  wine
, symlinkJoin
, makeWrapper
#, <other inputs>
}:
let
  unwrapped = buildGoModule rec {
    # Current derivation content goes here
  };
in
symlinkJoin {
  name = "vinegar";
  paths = [ unwrapped ];
  buildInputs = [ makeWrapper ];
  postBuild = ''
    wrapProgram $out/bin/vinegar \
      --prefix PATH : ${lib.makeBinPath [ wine ]}
  '';
}
```
I put the wrapping step in a separate derivation from the main build so that a user does not have to rebuild all of vinegar if they override the wine version.

To use this with staging wine, you could do what grapejuice did in [`all-packages.nix`](https://github.com/NixOS/nixpkgs/blob/23357ad31e17554d09358ec32e09e1bcc771c56f/pkgs/top-level/all-packages.nix#L38027-L38029) to set the wine version, using staging instead of unstable.
