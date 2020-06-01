From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hydra-unstable-2020-04-16 is broken on 20.03
Date: Mon, 01 Jun 2020 21:25:14 +0000
Message-ID: <89305.c637110547@nixpkgs.nixlore.dev>
In-Reply-To: <89305@nixpkgs.nixlore.dev>
References: <89305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89305#issuecomment-637110547
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into the same issue. I added this a few days ago:

```
  nixpkgs.overlays = [
    (self: super: {
      hydra-unstable = super.hydra-unstable.overrideAttrs (_: {
        patches = [
          (super.fetchpatch {
            url = "https://github.com/NixOS/hydra/commit/15a45f1a8a867369bb58991fbcf58366b10cc62d.patch";
            sha256 = "1zmrym2wx6q4bvqxz319xnc16l484bmkqbwah5gh18q4204xdssc";
          })
        ];
      });
    })
  ];
```
