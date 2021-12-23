From: "JohannesRudolph" <JohannesRudolph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-clasp: expose nodejs version to allow overriding?
Date: Thu, 23 Dec 2021 08:32:29 +0000
Message-ID: <151868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151868
X-GitHub-Login: JohannesRudolph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to install `google-clasp` which is built from an npm package. However, it defaults to `nodejs-10_x` but I want to use a newer version of node for it. This is the package experssion, which does not seem to set/expose the nodejs argument

https://github.com/NixOS/nixpkgs/blob/9ab7d12287ced0e1b4c03b61c781901f178d9d77/pkgs/development/misc/google-clasp/default.nix#L3-L8

And here's the defaulting to `nodejs-10_x`

https://github.com/NixOS/nixpkgs/blob/9ab7d12287ced0e1b4c03b61c781901f178d9d77/pkgs/development/misc/google-clasp/google-clasp.nix#L5

This means I cannot do 

```nix
pkgs.mkShell {
  buildInputs = [
    pkgs.nodejs-16_x
    (pkgs.google-clasp.override { nodejs = pkgs.nodejs-16_x; })
  ]
}
```

Or is there another way to achieve this override?

Other packages, e.g. `yarn` expose nodejs, which allows easy overriding
https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/development/tools/yarn/default.nix#L1

I was thinking of just threading through a nodejs arg from default.nix to google-clasp.nix. Can maybe one of the maintainers (e.g. @mweinelt) comment on if a PR like that would be welcome?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/151868
