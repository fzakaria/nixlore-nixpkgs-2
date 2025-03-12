From: "cnf" <cnf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: blueman fails to execute ps
Date: Wed, 12 Mar 2025 07:35:54 +0000
Message-ID: <206676.c2716903604@nixpkgs.nixlore.dev>
In-Reply-To: <206676@nixpkgs.nixlore.dev>
References: <206676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206676#issuecomment-2716903604
X-GitHub-Login: cnf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a note for people having this issue, and @erdnaxe if you still need it, I solve this with:

```nix
let
    blueman-patched = pkgs.blueman.overrideAttrs (finalAttrs: previousAttrs: {
        buildInputs = previousAttrs.buildInputs ++ [pkgs.procps];
      });
in
```

So really, the blueman pkg just need propc added to the buildInputs
