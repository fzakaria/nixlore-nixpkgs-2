From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add matrix corporal
Date: Mon, 03 Aug 2020 12:36:28 +0000
Message-ID: <93777.c667998771@nixpkgs.nixlore.dev>
In-Reply-To: <93777@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777#issuecomment-667998771
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/75584 has been merged and makes creating `settings` options easier. Right from the PR description you can see how adding a generic `settings` option becomes pretty straightforward:
```nix
{ lib, config, pkgs, ... }:
let
  format = pkgs.formats.json {};
in {
  options.settings = lib.mkOption {
    type = format.type;
    default = {};
  };

  config = {
    settings.foo = 10;
    settings.bar.baz = "Hello";
    environment.etc.test.source = format.generate "config.json" config.settings;
  };
}
```

I would recommend using this approach here. If interested and you have any questions, please let me know.
