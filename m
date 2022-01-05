From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pkgs.path: Avoid copying when used via flake
Date: Wed, 05 Jan 2022 14:58:48 +0000
Message-ID: <153594.c1005758911@nixpkgs.nixlore.dev>
In-Reply-To: <153594@nixpkgs.nixlore.dev>
References: <153594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153594#issuecomment-1005758911
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test operations done to get to that conclusion:

```
nix show-derivation $(nix eval --raw .\#nixosConfigurations.$(hostname).config.system.build.manual.optionsJSON --override-input nixpkgs github:hercules-ci/nixpkgs/flake-avoid-copying-nixpkgs-path)
# find the layz-options.json drv
nix show-derivation $that_drv # here: /nix/store/zga6r1jkxbrklp25s90x8iz1nyxb96qw-lazy-options.json.drv
```

we've confirmed that the eval did use your repo, our current flake lock for the test system does not include the docs split yet
