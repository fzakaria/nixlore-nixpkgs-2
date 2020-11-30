From: "lboklin" <lboklin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Request: Veloren
Date: Mon, 30 Nov 2020 15:54:13 +0000
Message-ID: <95226.c735872558@nixpkgs.nixlore.dev>
In-Reply-To: <95226@nixpkgs.nixlore.dev>
References: <95226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95226#issuecomment-735872558
X-GitHub-Login: lboklin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to write a derivation to add to my flake-based system:
```nix
{ 
    veloren =
      let
        velorenSrc = pkgs.fetchgit {
          url = "https://gitlab.com/veloren/veloren";
          rev = "v0.8.0";
          sha256 = "sha256-Y/z9pLVknTJbz0QkZFsXtgBkMlaYAmKcGS4dqy9ApSQ=";
          leaveDotGit = true;
        };
        system = "x86_64-linux";
        sources = import "${velorenSrc}/nix/sources.nix" { inherit system pkgs; };
      in
        import "${velorenSrc}/nix" { inherit system sources; };
    #...
}
```
The git-lfs stuff is handled already in there, but I get stuck on this error:
```
error: --- Error -------------------------------------------------------------------------------- nix
in pure evaluation mode, 'fetchurl' requires a 'sha256' argument
```
which originates from `/nix/store/fghm13lvj2l83bxradhxkjvn2x0h8n7k-nixpkgsMoz-src/rust-overlay.nix` (meaning I don't know what I can do about this). This is getting pulled in from here: https://gitlab.com/veloren/veloren/-/blob/bce6e1c6e953c4531519ee4c4138ea0a7e34bb78/nix/nixpkgs.nix
