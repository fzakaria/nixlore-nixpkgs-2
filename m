From: "aaronchall" <aaronchall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: 2106.1 -> 2111
Date: Fri, 31 Dec 2021 22:09:43 +0000
Message-ID: <149713.c1003458058@nixpkgs.nixlore.dev>
In-Reply-To: <149713@nixpkgs.nixlore.dev>
References: <149713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149713#issuecomment-1003458058
X-GitHub-Login: aaronchall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After adding the following `nixpkgs.overlays` entry to my `configuration.nix` file:

```
  nixpkgs.overlays = let
    owner = "buckley310";
    branchname = "vmwareview"; # branchname or rev
    pkgsReview = pkgs.fetchzip {
      url = "https://github.com/${owner}/nixpkgs/archive/${branchname}.tar.gz";
      sha256 = "12xcnbms1rgm720ca5w7gn7dgmf7kx098rkbzcq6ixyz0haabj28";
    };
  in [
    (self: super: {
      review = import pkgsReview { overlays = []; config = super.config; };
      vmware-horizon-client = self.review.vmware-horizon-client;
    })
  ];
```
and an entry for `vmware-horizon-client` in my `environment.systemPackages`, I have tested this change myself on my system and it successfully enables audio input and output - which means I get to give an old Windows computer a new home. Thank you, @buckley310 - I look forward to removing this overlay from my configuration.nix when this pull request is accepted.
