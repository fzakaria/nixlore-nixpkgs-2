From: "sandangel" <sandangel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubeswitch pkg missing the script that makes it work
Date: Mon, 18 Dec 2023 01:43:29 +0000
Message-ID: <237886.c1859410151@nixpkgs.nixlore.dev>
In-Reply-To: <237886@nixpkgs.nixlore.dev>
References: <237886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237886#issuecomment-1859410151
X-GitHub-Login: sandangel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
      flake.overlays.default = final: prev: with prev; {
        kubeswitch = kubeswitch.overrideAttrs (o: rec {
          postInstall = ''
            mv $out/bin/main $out/bin/switcher
          '';
        });
      };
```

This will help fix it.
