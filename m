From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: playwright
Date: Sat, 11 Feb 2023 10:19:21 +0000
Message-ID: <215450.c1426686442@nixpkgs.nixlore.dev>
In-Reply-To: <215450@nixpkgs.nixlore.dev>
References: <215450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215450#issuecomment-1426686442
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much.
Unfortunately, I tried adding it to my `/etc/nixos/configuration.nix`, my only config file at the moment.
This is the config that builds my entire OS.
I modified your example to fit with my current config.
```
users.users.adam = {
  isNormalUser = true;
  extraGroups = [ "wheel" "docker" "video" "audio" "networkmanager" "lp" "scanner" ];
  initalPassword = "...";
  packages = with pkgs; [
    (runCommand "wrapped-playwright" {} ''
    mkdir -p "$out/bin"
    makeWrapper "${playwright}/bin/playwright" "$out/bin/playwright" \
      -- set PLAYWRIGHT_BROWSERS_PATH "${playwright.browsers}"
  '')
  # my other packages for my sys are listed here below this ^ command
  ];
};
```
Ran: `sudo nixos-rebuild switch`
And got this error:
```
building Nix...
building the system configuration...
these 4 derivations will be built:
  /nix/store/bsx7xzh0sx2c23nbn2nn3b575rzql71m-wrapped-playwright.drv
  /nix/store/ng1i7fvj43pdrxdwr5havkjm6r4lsxir-user-environment.drv
  /nix/store/6y7145wam7pc4j479basmxpyz0mvpsxp-etc.drv
  /nix/store/j0x3ajrq8i0gv0dinwkzrrbm7xw0jjw4-nixos-system-nxbx-dsktp-22.11.2483.49efda9011e.drv
building '/nix/store/bsx7xzh0sx2c23nbn2nn3b575rzql71m-wrapped-playwright.drv'...
/build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 2: makeWrapper: command not found
error: builder for '/nix/store/bsx7xzh0sx2c23nbn2nn3b575rzql71m-wrapped-playwright.drv' failed with exit code 127
error: 1 dependencies of derivation '/nix/store/ng1i7fvj43pdrxdwr5havkjm6r4lsxir-user-environment.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6y7145wam7pc4j479basmxpyz0mvpsxp-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/j0x3ajrq8i0gv0dinwkzrrbm7xw0jjw4-nixos-system-nxbx-dsktp-22.11.2483.49efda9011e.drv' failed to build

```

I tried to add `makeWrapper` to the initial imports but it didn't work the way I thought it would.
I tried reading the docs about `makeWrapper` but they were all talking about package building not system wide configurations, so I wasn't sure how to apply the knowledge to my global config.

Should I start making a "sub" config where these special wrapper commands go? 
Then reference/include them in my main config?
