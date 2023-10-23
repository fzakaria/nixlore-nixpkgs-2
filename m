From: "fdietze" <fdietze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm-mini-greeter not starting none+bspwm session
Date: Mon, 23 Oct 2023 05:27:50 +0000
Message-ID: <108289.c1774460808@nixpkgs.nixlore.dev>
In-Reply-To: <108289@nixpkgs.nixlore.dev>
References: <108289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108289#issuecomment-1774460808
X-GitHub-Login: fdietze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related for `herbstluftwm`: I think I broke `none+herbstluftwm` it with this fix: https://github.com/NixOS/nixpkgs/pull/237364

But I don't know what the correct solution should be to fix both use-cases.

Workaround:

```
      windowManager = {
        herbstluftwm.enable = true;
        session = [{
          name = "herbstluftwm";
          # workaround for https://github.com/NixOS/nixpkgs/pull/237364
          start = ''
            ${pkgs.herbstluftwm}/bin/herbstluftwm --locked 2>&1 > /tmp/herbstlog
          '';
        }];
      };
```
