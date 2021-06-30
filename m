From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pufferpanel: init at 2.2.0
Date: Wed, 30 Jun 2021 00:47:46 +0000
Message-ID: <128243.c871015646@nixpkgs.nixlore.dev>
In-Reply-To: <128243@nixpkgs.nixlore.dev>
References: <128243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128243#issuecomment-871015646
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further investigation revealed the required binaries change at runtime (and it's not feasible to include every single possible dependency) so this package so I've adapted the package for something like:
```nix
pkgs.pufferpanel.override {
    pathDeps = [ pkgs.openjdk16 ];
}
```

Oh also, thanks for the review as usual Sandro (:
