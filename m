From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-perl and nix-serve fails to build
Date: Tue, 08 Feb 2022 10:25:14 +0000
Message-ID: <158579.c1032448799@nixpkgs.nixlore.dev>
In-Reply-To: <158579@nixpkgs.nixlore.dev>
References: <158579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158579#issuecomment-1032448799
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like a mismatch between nix and nix-perl. It's building nix-perl 2.3 against nix 2.6, which doesn't work.

I've used the workaround mentionend here:  https://github.com/edolstra/nix-serve/issues/28 is fixed
```nix 
    nixpkgs.overlays = [
      (self: super: {
        nix-serve = super.nix-serve.override { nix = pkgs.nix_2_3; };
      })
    ];
```
To be able to build on unstable. Is that not required anymore or is there a different way to get it to work on unstable now?
