From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: screen unlocking broken by recent pam changes (in most lockers)
Date: Wed, 02 Feb 2022 03:05:51 +0000
Message-ID: <157112.c1027531421@nixpkgs.nixlore.dev>
In-Reply-To: <157112@nixpkgs.nixlore.dev>
References: <157112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157112#issuecomment-1027531421
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Meanwhile, one can use an overlay and rebuild only the needed packages:
e.g.:
- Download `suid-wrapper-path.patch` from above PR and save it in the overlay folder

```nix
final: prev: let
  pam = prev.pam.overrideAttrs (attrs: {
    patches = [ ./suid-wrapper-path.patch ];
  });
in {
  plasma5Packages = prev.plasma5Packages.overrideScope' (
    finalx: prevx: {
      plasma5 = prevx.plasma5.overrideScope' (
        finaly: prevy: {
          kscreenlocker = prevy.kscreenlocker.override { inherit pam; };
        }
      );
    }
  );
}
```
