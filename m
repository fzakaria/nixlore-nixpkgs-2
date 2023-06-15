From: "MarSoft" <MarSoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moonraker and optional runtime dependencies
Date: Thu, 15 Jun 2023 13:30:27 +0000
Message-ID: <236834.c1593069836@nixpkgs.nixlore.dev>
In-Reply-To: <236834@nixpkgs.nixlore.dev>
References: <236834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236834#issuecomment-1593069836
X-GitHub-Login: MarSoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tested. It didn't work the way I expected it to:

```
services.moonraker = {
  enable = true;
  useGpiod = true; // this causes an error "the option `services.moonraker.useGpiod` does not exist"
  settings = {...};
};
```

I now understand that you added the option to `pkgs.moonraker`, but `services.moonraker` does not support overriding a package used (many services have a `package` option for that).

I think your fix can be used as follows:
```
nixpkgs.overlays = [(final: prev: {
  moonraker = prev.moonraker.override { useGpiod = true; };
})];
```
which is still not ideal but certainly better than my current hack.

But your code seemingly has a typo, here's an error message:
```
building the system configuration...                                                                      
error: syntax error, unexpected ';', expecting ')'
                                                                                                          
       at /mnt/data/nixpkgs/pkgs/servers/moonraker/default.nix:22:4:                                 

           21|   ++ (lib.optionals useGpiod [ libgpiod ])                                                 
           22|   );
             |    ^
           23| in stdenvNoCC.mkDerivation rec {                                                           
(use '--show-trace' to show detailed location information)
```
Looks like there's a missing `)`.
After fixing it locally, it seemingly works as expected.
But it would be good to also have one of the following:
1. Propagate `useGpiod` option to `services.moonraker`; or
2. Add `package` option to `services.moonraker` to allow easily override package without using overlays, with documented example value `package = pkgs.moonraker.override {useGpiod = true;};`; or
3. Automatically decide if `useGpiod` is needed based on `services.moonraker.settings` (but I think this is overcomplicated).
