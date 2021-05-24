From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: ati drivers are no longer supported by any kernel >=4.1
Date: Mon, 24 May 2021 12:16:31 +0000
Message-ID: <123972.c847003110@nixpkgs.nixlore.dev>
In-Reply-To: <123972@nixpkgs.nixlore.dev>
References: <123972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123972#issuecomment-847003110
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mudrii Just took a look at your config, the workaround isn't working because it isn't applied to the unstable channel that is imported here: https://github.com/mudrii/nixlenovodot/blob/master/configuration.nix#L9 .
It should look like this:
```nix
let
  unstable = import <unstable> {
    config.allowUnfree = true;
    overlays = [
      (_: prev: {

        prev.linuxPackagesFor = kernel:
          (prev.linuxPackagesFor kernel).extend (_: _: { ati_drivers_x11 = null; });

      })
    ];
  };
in
```
Alos can you post the output of `nix-shell -p nix-info --run "nix-info -m"` again (after updating yout channels), would be good to know what nixpkgs revision this happens on.
