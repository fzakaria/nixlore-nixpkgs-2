From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zola doesn't build on my M1 Darwin
Date: Sun, 26 Sep 2021 20:51:37 +0000
Message-ID: <139208.c927368204@nixpkgs.nixlore.dev>
In-Reply-To: <139208@nixpkgs.nixlore.dev>
References: <139208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139208#issuecomment-927368204
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @0x4A6F.

Here's another way of applying the fix that doesn't require a overlay, which works for my use case:
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
  inputs.flake-utils.url = "github:numtide/flake-utils";

  outputs = { self, nixpkgs, flake-utils }: flake-utils.lib.eachDefaultSystem (system:
    let
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      devShell = pkgs.mkShell {
        nativeBuildInputs = with pkgs; [ (zola.overrideAttrs (old: { buildInputs = old.buildInputs ++ [ libsass ]; })) ];
      };
    }
  );
}
```
