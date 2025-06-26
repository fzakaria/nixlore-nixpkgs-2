From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: COSMIC Desktop Environment
Date: Thu, 26 Jun 2025 18:12:09 +0000
Message-ID: <259641.c3009387090@nixpkgs.nixlore.dev>
In-Reply-To: <259641@nixpkgs.nixlore.dev>
References: <259641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259641#issuecomment-3009387090
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone address a solution to this issue "add language settings unavailable" here https://github.com/lilyinstarlight/nixos-cosmic/issues/566#issuecomment-3008076200 . I didn't test it yet (not sure how) but I think I better share it here.

I tried to add this but it doesn't build : 
```
nixpkgs.overlays = [ ( final: prev:
  prev.cosmic-settings.overrideAttrs (oldAttrs: rec {
    src = prev.fetchFromGitHub {
      owner = "kajusnau";
      repo = "cosmic-settings";
      rev = "locale-rs-patch";
      hash = "sha256-8VO17z2nd1PGe1rWyAky06HyLRqrV8DZCEvZ1AUICoI=";
    };
    cargoDeps = prev.rustPlatform.fetchCargoVendor {
      inherit src;
      hash = "sha256-CpBa2NLirHMcSMO0l8mxD+d6JPP6qkbtdYYrUqgWBuE=";
    };
  })
) ];
```
I get errors.
