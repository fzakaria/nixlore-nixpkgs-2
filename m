From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document NixOS module inputs
Date: Mon, 02 Aug 2021 14:49:09 +0000
Message-ID: <132419.c891088802@nixpkgs.nixlore.dev>
In-Reply-To: <132419@nixpkgs.nixlore.dev>
References: <132419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132419#issuecomment-891088802
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The NixOS module internally specifies these arguments:
- `lib`
- `config`
- `options`

The module system allows adding arbitrary other arguments however, using either `_module.args`, `args` (which is implemented with `_module.args`) or `specialArgs` (whose values can be used in `imports`). NixOS uses these to add some NixOS specific arguments (see https://github.com/NixOS/nixpkgs/blob/master/nixos/lib/eval-config.nix):
- `pkgs` via `_module.args`
- `baseModules` via `args`
- `extraModules` via `args`
- `modules` via `args`
- `modulesPath` via `specialArgs`

Finally, the user can add arbitrary attributes as well using mainly `_module.args`
