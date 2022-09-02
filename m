From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuPG regression with YubiKey
Date: Fri, 02 Sep 2022 01:01:31 +0000
Message-ID: <188228.c1234952403@nixpkgs.nixlore.dev>
In-Reply-To: <188228@nixpkgs.nixlore.dev>
References: <188228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188228#issuecomment-1234952403
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That patch works for me with the home-manager module by applying the patch with `overrideAttrs`.
```nix
  programs.gpg = {
    enable = true;
    package = pkgs.gnupg.overrideAttrs (final: prev: {
      patches = prev.patches ++ [
        (pkgs.fetchpatch {
          name = "fix-yubikey.patch";
          url = "https://files.gnupg.net/file/data/io6l7fvfebflbqm44ll3/PHID-FILE-7ppyegfowo5do2d6izc4/file";
          sha256 = "sha256-J/PLSz8yiEgtGv+r3BTGTHrikV70AbbHQPo9xbjaHFE=";
        })
      ];
    });
    # ...
};
```
