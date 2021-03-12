From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rust: cannot determine cargoSha256
Date: Fri, 12 Mar 2021 03:45:41 +0000
Message-ID: <107070.c797214628@nixpkgs.nixlore.dev>
In-Reply-To: <107070@nixpkgs.nixlore.dev>
References: <107070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107070#issuecomment-797214628
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This workaround worked for me: https://discourse.nixos.org/t/is-it-possible-to-override-cargosha256-in-buildrustpackage/4393/4

Example usage in my overlay:

```nix
let
  nixpkgs-unstable-for-bupstash-source = super.fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "29b0d4d0b600f8f5dd0b86e3362a33d4181938f9";
    sha256 = "sha256:10cafssjk6wp7lr82pvqh8z7qiqwxpnh8cswnk1fbbw2pacrqxr1";
  };
  nixpkgs-unstable-for-bupstash = import nixpkgs-unstable-for-bupstash-source {};
in
  # This override incantation is from https://discourse.nixos.org/t/is-it-possible-to-override-cargosha256-in-buildrustpackage/4393/4.
  bupstash_unstable = super.callPackage (nixpkgs-unstable-for-bupstash-source + "/pkgs/tools/backup/bupstash/default.nix") {
    rustPlatform = super.rustPlatform // {
      buildRustPackage = args:
        (super.rustPlatform.buildRustPackage (args // {
          src = self.fetchFromGitHub {
            owner = "andrewchambers";
            repo = "bupstash";
            rev = "b719a11b3f9f3e6f2f2cf077a5d05d3f63166f0f"; # update `version` accordingly if you change this
            sha256 = "0ik8zg0798qk5w07kwgaw79gzppdx09jwjw4snd1ahc6igyhl81f";
          };
          cargoSha256 = "0bliiap4n2nrwf0mh028q0cqr2vhk9k9sjvnsm1cz9swqx6xrn8f";
        })).overrideAttrs (old: {
          patches = (old.patches or []) ++ [
            # TODO Remove once https://github.com/andrewchambers/bupstash/pull/108 is merged and available.
            (self.fetchpatch {
              name = "bupstash-Retry-without-O_NOATIME-when-lacking-permission-for-it.patch";
              url = "https://github.com/nh2/bupstash/commit/119bbca9d36a9cf57a07f0e9710f1b87ed0966f4.patch";
              sha256 = "078r9b13nq55na9p2fray2njb4yi8hnkiama0ffsckclcwjycd8m";
            })
          ];
        });
    };
  };
```
