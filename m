From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.config.allowUnfreePredicate does not work with flakes
Date: Thu, 05 Jan 2023 12:44:46 +0000
Message-ID: <118115.c1372169802@nixpkgs.nixlore.dev>
In-Reply-To: <118115@nixpkgs.nixlore.dev>
References: <118115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118115#issuecomment-1372169802
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `error: attribute 'system' missing`

Your module takes a `system` argument, but nothing sets that. You should use `pkgs.system` ~or `config.nixpkgs.system`~ instead.

----------------

> ```nix
> pkgs-nixos-20-09 = import nixpkgs-nixos-20-09 config.nixpkgs;
> ```

You want
```nix
import nixpkgs-nixos-20-09 { inherit (config.nixpkgs) localSystem crossSystem config overlays; }
```

-------------

I think we might want to add a warning in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/misc/nixpkgs.nix if both `nixpkgs.pkgs` and `nixpkgs.config` are set, to make it clear that the latter is ignored. cc @roberth
