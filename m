From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anuko-time-tracker: init at 1.22.19.5806
Date: Fri, 10 Feb 2023 23:07:33 +0000
Message-ID: <214063.c1426468251@nixpkgs.nixlore.dev>
In-Reply-To: <214063@nixpkgs.nixlore.dev>
References: <214063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214063#issuecomment-1426468251
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Note:** Below comment is not relevant to this PR, but an account of what I've learned searching for the answer to the question "How do I already use the changes in this PR before it is officially merged into nixpkgs?"

Thanks to suggestions from @robbevp I managed to create an overlay that brings the anuko-time-tracker package from my nixpkgs fork into my flake, as well as import the anuko-time-tracker NixOS module for the service from my nixpkgs fork into the configuration of one of my hosts. At the end I struggled quite a bit with the fact that it would not honor the allowUnfree config setting, but I managed to get that working too:

First I added my nixpkgs fork on the anuko-time-tracker branch as an input to my servers configuration `flake.nix`:
```
{
  ...
  inputs.my-nixpkgs.url = "github:michaelshmitty/nixpkgs/anuko-timetracker";
  ...
}
```
Then I had to re-import my-nixpkgs to be able to set the config to allowUnfree = true; Otherwise it would not evaluate the anuko-time-tracker package even though my host configuration has nixpkgs.config.allowUnfree = true; set. This tripped me up for quite a while. I managed to fix it with some help from SO like this:
```
outputs = { self, nixpkgs, my-nixpkgs, ... }:
  let
    ...
    my-nixpgs-with-anuko = import my-nixpkgs {
        system = "x86_64-linux";
        config.allowUnfree = true;
    };
  in
  {
    nixosConfigurations = {
      some-hostname = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";
          modules = [
            # Bring in the package:
            ({ pkgs, ... }: {
              nixpkgs.overlays = [
                (self: super: {
                  anuko-time-tracker = my-nixpgs-with-anuko.anuko-time-tracker;
                })
              ];
            })
            # Bring in the Nixos module for the service:
            "${my-nixpkgs}/nixos/modules/services/web-apps/anuko-time-tracker.nix"
            ./machines/some-hostname
          ];
        };
    };
    ... 
  }
```

Then in `./machines/some-hostname/default.nix` I was finally able to do:
```
services.anuko-time-tracker.enable = true;
```

If anyone has suggestions on how this can be improved, I'm all ears. If not, I hope it can help someone else who's had this question.
