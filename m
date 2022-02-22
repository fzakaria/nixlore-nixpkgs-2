From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages.ghc: 8.10.7 -> 9.0.2
Date: Tue, 22 Feb 2022 12:53:40 +0000
Message-ID: <160733.rc811914259@nixpkgs.nixlore.dev>
In-Reply-To: <160733.rc811906312@nixpkgs.nixlore.dev>
References: <160733@nixpkgs.nixlore.dev> <160733.rc811906312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160733#discussion_r811914259
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -35575,36 +35374,6 @@ self: {
> [...]
> -         directory filepath ghc-prim http-types parsec scientific text
> -         transformers unordered-containers vector
> -       ];
> -       description = "Fast combinator parsing for bytestrings and text";
> -       license = lib.licenses.bsd3;
> -     }) {};
> -
> -  "attoparsec_0_14_4" = callPackage

agree. I think we should not touch the default one, just add a new attribute for old version so in elmPackages we could do just something like:

```nix
      attoparsec = self.attoparsec_0_13;
```

if this problem is specific to just elmPackages I can also just do specific override in place there. Let me know if you want me to open PR. I think it should be your call since I don't know if something else depends on attoparsec 0.13 (likely all things that depend on snap will).
