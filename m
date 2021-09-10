From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcp9020cdw{lpr,-cupswrapper}: init at 1.1.2
Date: Fri, 10 Sep 2021 16:24:26 +0000
Message-ID: <136897.c917036400@nixpkgs.nixlore.dev>
In-Reply-To: <136897@nixpkgs.nixlore.dev>
References: <136897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136897#issuecomment-917036400
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please test the changes by adding 
```nix
  nixpkgs.overlays = let 
    # Change this path to your local nixpkgs
    myPkgs = /home/artturin/nixgits/nixpkgs1;
  in [
    (self: super: {
      my = import myPkgs { overlays = []; config = super.config; };
      dcp9020cdwlpr = self.my.dcp9020cdwlpr;
      dcp9020cdw-cupswrapper = self.my.dcp9020cdw-cupswrapper;
    })
  ];
```
to your config
