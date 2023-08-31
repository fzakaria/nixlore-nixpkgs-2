From: "Brawl345" <Brawl345@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blackd not working: "aiohttp dependency is not installed"
Date: Thu, 31 Aug 2023 16:26:38 +0000
Message-ID: <224991.c1701369542@nixpkgs.nixlore.dev>
In-Reply-To: <224991@nixpkgs.nixlore.dev>
References: <224991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224991#issuecomment-1701369542
X-GitHub-Login: Brawl345
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nhooey The whole python3 expression needs to be inside brackets, just add the rest to the list:

```nix
{ pkgs, ... }:

{
  home.packages = [
     pkgs.ffmpeg
     pkgs.fq
     pkgs.somepackage
     (pkgs.python3.withPackages (ps: with ps; [ black ] ++ pkgs.black.optional-dependencies.d))
     pkgs.rclone
     pkgs.someotherpackage
  ]
}
```

See also: https://nixos.wiki/wiki/Nix_by_example#Lists
