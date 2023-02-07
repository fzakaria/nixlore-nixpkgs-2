From: "ProducerMatt" <ProducerMatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: displaylink / evdi build broken
Date: Tue, 07 Feb 2023 04:08:34 +0000
Message-ID: <200124.c1420170953@nixpkgs.nixlore.dev>
In-Reply-To: <200124@nixpkgs.nixlore.dev>
References: <200124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200124#issuecomment-1420170953
X-GitHub-Login: ProducerMatt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Workaround found by coercing evdi to the latest version with the following overlay:

```nix
final: prev: {
  linuxPackages_latest =
    prev.linuxPackages_latest.extend
      (lpfinal: lpprev: {
        evdi =
          lpprev.evdi.overrideAttrs (efinal: eprev: {
            version = "1.12.0-git";
            src = prev.fetchFromGitHub {
              owner = "DisplayLink";
              repo = "evdi";
              rev = "bdc258b25df4d00f222fde0e3c5003bf88ef17b5";
              sha256 = "sha256-mt+vEp9FFf7smmE2PzuH/3EYl7h89RBN1zTVvv2qJ/o=";
            };
          });
      });
  displaylink = prev.displaylink.override {
    inherit (final.linuxPackages_latest) evdi;
  };
}
```

At least it builds. I can't test it because I can't get the display to show up, but that's likely unrelated to the issue.
