From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gnuradio.pkgs: init + 3.8 -> 3.9
Date: Tue, 22 Dec 2020 18:35:25 +0000
Message-ID: <106599.c749709846@nixpkgs.nixlore.dev>
In-Reply-To: <106599@nixpkgs.nixlore.dev>
References: <106599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106599#issuecomment-749709846
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the review @FRidh. I'd really like to satisfy your comments, but I don't know how :/ and the issues you present are issues present in other ecosystems so it all leads to https://github.com/NixOS/rfcs/pull/83 ... I wonder whether it'd be too versatile to exactly imitate what's going on in `python-packages.nix`, and for sure 1 thing that I would like to at least know how to imitate is this:

How to create an attribute set like this:

```nix
  pkg1 = callPackage ./pkgs1.nix { };
  pkg2 = callPackage ./pkgs2.nix { };
  # ...
```

Where the `callPackage` of each expression is aware of the other attributes defined like it. Meaning that if `pkg2` depend on `pkg1` you _**don't**_ have to:

```nix
  pkg1 = callPackage ./pkgs1.nix { };
  pkg2 = callPackage ./pkgs2.nix {
    inherit pkg1;
  };
  # ...
```

(Inheritance happens automatically)

I also discussed this with @KarlJoad on https://github.com/NixOS/nixpkgs/commit/4625b75d5a0141107f245f5af9784fecf1c579f5 regarding https://github.com/NixOS/nixpkgs/issues/65398 (@KarlJoad - invited for discussion and for us to perhaps gain some mileage through this PR as well :)).
