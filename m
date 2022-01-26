From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linphone broken by upgrading soci; it builds but doesn't launch a GUI
Date: Wed, 26 Jan 2022 06:26:02 +0000
Message-ID: <144577.c1021902861@nixpkgs.nixlore.dev>
In-Reply-To: <144577@nixpkgs.nixlore.dev>
References: <144577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144577#issuecomment-1021902861
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running into the same problem. I'll try the workaround above and see whether it helps me as well. I'm on unstable but my pin is a month old; is this maybe fixed now?

Edit: I ended up taking @mm--'s approach and used an `override` on `soci`, but only for `liblinphone`.

```nix
let liblinphoneWithOlderSoci = pkgs.liblinphone.override {
      soci = pkgs.soci.overrideAttrs (old: rec {
        pname = "soci";
        version = "4.0.1";
        src = pkgs.fetchFromGitHub {
          owner = "SOCI";
          repo = pname;
          rev = version;
          sha256 = "sha256-d4GtxDaB+yGfyCnbvnLRUYcrPSMkUF7Opu6+SZd8opM=";
        };
      });
    };
in pkgs.linphone.override { liblinphone = liblinphoneWithOlderSoci; }
```
