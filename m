From: "MangoIV" <MangoIV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugins built with `vimUtils.buildVimPlugin` require a `pname` attribute
Date: Sat, 01 Oct 2022 13:06:11 +0000
Message-ID: <193903.c1264360067@nixpkgs.nixlore.dev>
In-Reply-To: <193903@nixpkgs.nixlore.dev>
References: <193903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193903#issuecomment-1264360067
X-GitHub-Login: MangoIV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can add a `pname` but this is how you're supposed to specify vimPlugins; this also how it's done how it's done in the manual:
```nix
  nvim-agda = pkgs.vimUtils.buildVimPlugin rec {
    name = "nvim-agda";
    pname = name; # this is how I fixed the issue
    src = pkgs.fetchFromGitHub {
      owner = "ashinkarov";
      repo = "nvim-agda";
      rev = "4b347ab08157614e5acb2a9d5103115521ffa447";
      sha256 = "idMSFkWoWO3GpK/sJsqChYu34EpMoTmnvuqQI9R8PWk=";
    };
  };
``` 

I'm  also not the only one who declares their plugins like this; e.g. `cornelis-vim` which I depend on (from outside of nixpkgs) also broke.
