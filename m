From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Allow unfree packages with `nix shell`
Date: Sat, 25 Mar 2023 15:57:11 +0000
Message-ID: <166220.c1483856765@nixpkgs.nixlore.dev>
In-Reply-To: <166220@nixpkgs.nixlore.dev>
References: <166220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166220#issuecomment-1483856765
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Norbert (NobbZ) suggest the following on discord, which seems to work well:
```nix
inputs = {
  nixunstable.url = "github:NixOS/nixpkgs/nixos-unstable";
};

outputs = { nixunstable }: {
  devShells.x86_64-linux.default = let
      pkgs = import nixunstable { system = "x86_64-linux"; config.allowUnfree = true; };
  in pkgs.callPackage ./myshelll.nix {};
};
```
