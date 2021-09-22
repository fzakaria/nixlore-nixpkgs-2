From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Popups are broken in Jetbrains applications
Date: Wed, 22 Sep 2021 16:32:59 +0000
Message-ID: <138310.c925093423@nixpkgs.nixlore.dev>
In-Reply-To: <138310@nixpkgs.nixlore.dev>
References: <138310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138310#issuecomment-925093423
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For now I've solved my problem by manual downgrade:

```
  nixpkgs = {
    overlays = [
      (self: super: {
        old-idea = pkgs.jetbrains.idea-ultimate.overrideDerivation
          (old: {
            name = "idea-ultimate-2021.2";
            src = pkgs.fetchurl {
              url = "https://download.jetbrains.com/idea/ideaIU-2021.2-no-jbr.tar.gz";
              sha256 = "0gbx1ngf8i2a0dvysw5g0ikakq4a7gghb4rjk7c99jwzwq9hckjm"; 
            };
          });
      })
    ];
```

Though, probably, it should be done in nixpkgs for all the `jetbrains.*` packages.
