From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why is there random_1_2_0 in hackage-packages.nix?
Date: Tue, 30 Jun 2020 13:16:00 +0000
Message-ID: <91733.c651783472@nixpkgs.nixlore.dev>
In-Reply-To: <91733@nixpkgs.nixlore.dev>
References: <91733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91733#issuecomment-651783472
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this is the kind of problem setting specific versions that work together tries to avoid. What you can try is to override the version of random globally. That should work if all packages you depend on (indirectly) work with that version (if not I'm actually not sure if that is even theoretically resovable with haskell):

```nix
let mhp = pkgs.haskellPackages.override {
      overrides = self: super: {
        random = super.random_1_2_0;
      };
  };
in mhp.callPackage ./bla.nix { }
```
