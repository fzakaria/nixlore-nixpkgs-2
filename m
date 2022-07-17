From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit hash is not deterministic anymore
Date: Sun, 17 Jul 2022 11:06:54 +0000
Message-ID: <179623.c1186483430@nixpkgs.nixlore.dev>
In-Reply-To: <179623@nixpkgs.nixlore.dev>
References: <179623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179623#issuecomment-1186483430
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm seeing behavior that I think may be related to this issue. Please consider the derivation contained within the following flake:
```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/fe4be92e42ef0ebf5bf9e9fdc73ed6832b00e6d3";
  };

  outputs = { self, nixpkgs }: 
  let
    pkgs = nixpkgs.legacyPackages.x86_64-linux;
  in
  {
    defaultPackage.x86_64-linux = pkgs.fetchgit {
      #sha256 = pkgs.lib.fakeSha256; # suggests sha256-FZOLqCJkg/SSzAdAnL+51vl1iTPhoTxEHFvnrDK4iKY=
      #sha256 = nixpkgs.lib.fakeSha256; # suggests sha256-cyGMnYVHa9MjaU8gDy4tlPKwFivkErue1GgnbKjNnt8=
      #sha256 = ""; # suggests sha256-FZOLqCJkg/SSzAdAnL+51vl1iTPhoTxEHFvnrDK4iKY=
      url = "https://github.com/golang/go";
      rev = "913e3713bed373f85c7cdb933d3714dd587e685e";

      leaveDotGit = true;
    };
  };
}
```

Changing the dummy value of `sha256` results in different suggested replacement values. It seems to me that any value except for the corrected one should result in the same suggestion.

Furthermore, all suggestions _do_ build successfully (so the allowed values of `sha256` are not  unique) but the only one that actually respects `leaveDotGit = true` is the empty string case. This may indicate a separate problem with `fetchgit`.
