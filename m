From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error building aarch64-unknown-linux-musl-binutils deriviation on Darwin aarch64
Date: Sat, 16 Dec 2023 20:11:50 +0000
Message-ID: <163684.c1858921235@nixpkgs.nixlore.dev>
In-Reply-To: <163684@nixpkgs.nixlore.dev>
References: <163684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163684#issuecomment-1858921235
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, seems to work:

```nix
{
  inputs.nixpkgs.url = "github:nixos/nixpkgs/master";
  outputs = {
    self,
    nixpkgs,
  }: {
    devShells.aarch64-darwin.default = let
      pkgs = import nixpkgs {system = "aarch64-darwin";};
    in
      pkgs.mkShell {
        buildInputs = with pkgs; [
          pkgsCross.aarch64-multiplatform-musl.gccStdenv
          bzip2
        ];
      };
  };
}
```

```console
$ nix develop
$ type -p bzip2
/nix/store/qay0pa86lb712162d6m5lyw62iczb71d-bzip2-1.0.8-bin/bin/bzip2
```

Based on https://discourse.nixos.org/t/suggest-closing-issue/32473/2 @abathur may be able to help with closing.
