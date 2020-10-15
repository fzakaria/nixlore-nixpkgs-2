From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stripe CLI
Date: Thu, 15 Oct 2020 15:07:15 +0000
Message-ID: <100609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100609
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The Stripe CLI helps you build, test, and manage your Stripe integration right from the terminal.

**Metadata**

* homepage URL: https://stripe.com/docs/stripe-cli
* source URL: https://github.com/stripe/stripe-cli/
* license: Apache
* platforms: unix, linux, darwin


I already made this, and it seemed to be good enough for my purposes:

```
  stripeCli =
    let
      src = builtins.fetchurl {
        url = "https://github.com/stripe/stripe-cli/releases/download/v1.5.3/stripe_1.5.3_linux_x86_64.tar.gz";
        sha256 = "sha256:0hbiv043h00n4xhzs1hbvgn7z1v91mb8djbd51qmbm12ab9qdr6c";
      };
    in
      pkgs.stdenv.mkDerivation {
        name = "stripe-cli";
        buildCommand = ''
          mkdir -p $out/bin
          tar xvzf ${src} --directory $out/bin
        '';
      };
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100609
