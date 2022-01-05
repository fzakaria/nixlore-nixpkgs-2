From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgs.path: Avoid copying when used via flake
Date: Wed, 05 Jan 2022 14:16:47 +0000
Message-ID: <153594.c1005722715@nixpkgs.nixlore.dev>
In-Reply-To: <153594@nixpkgs.nixlore.dev>
References: <153594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153594#issuecomment-1005722715
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yes, that was without flakes, we ran `nix-instantiate -vvvvv /nix/store/mf2c1hpfds2fv501d1jc6pxc07qym974-nixpkgs/nixos -A config.system.build.manual`, where the store path in there was a freshly added checkout of your branch. hadn't even checked the flake case because we remembered the non-flake case would suffer.

checked the flake case with your additional commit now though, and we still see a lot of copying happening:
```❯ nix show-derivation /nix/store/6gjsp6s79qggw0sz9lnbl2bin8lhd6pq-lazy-options.json.drv
{
  "/nix/store/6gjsp6s79qggw0sz9lnbl2bin8lhd6pq-lazy-options.json.drv": {
    "outputs": {
      "out": {
        "path": "/nix/store/za8h4fvkrnvyyrsf4936scfwq6afmad0-lazy-options.json"
      }
    },
    "inputSrcs": [
      "/nix/store/6b1v21x04fxr6w84nl8424xd2x6r304g-lib",
      "/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh",
      "/nix/store/an5jjcrjay229b0kfckyza3dnfif0kzh-nixos",
      "/nix/store/ns935b2vvx5i7hwmlz8c8bdxz1frhhxm-pkgs-lib"
    ],
```

not sure there's a good way to solve this if `builtins.storePath` isn't available from pure evaluations. the best we can think of right now is to inject a differentiator from the flake: if it's not present use `storePath`, if it is present pull `lazy-options.json` from a nixpkgs flake output that contains exactly the derivation required to build lazy-options
