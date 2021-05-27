From: "Ashe" <Ashe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [unstable] discord: 0.0.14 -> 0.0.15
Date: Thu, 27 May 2021 18:29:06 +0000
Message-ID: <124537.c849848445@nixpkgs.nixlore.dev>
In-Reply-To: <124537@nixpkgs.nixlore.dev>
References: <124537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124537#issuecomment-849848445
X-GitHub-Login: Ashe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone who sees this in the future, I fixed this by adding this overlay:
```nix
    nixpkgs.overlays = [ (self: super: { 
      discord = super.discord.overrideAttrs (_: { 
        src = builtins.fetchTarball https://discord.com/api/download?platform=linux&format=tar.gz; 
      });
    })];
```

@ldesgoui Sorry for the confusion. The reason I was asking was because I noticed that stable was ***more up-to-date*** than unstable, but that was due to the backporting being a manual process whereas the unstable update was automatic and lagged behind slightly. Regardless the overlay above fixes things :)
