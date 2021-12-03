From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] [RFC22, RFC78] NixOS a la carte (proof of concept)
Date: Fri, 03 Dec 2021 17:17:19 +0000
Message-ID: <148456.c985691421@nixpkgs.nixlore.dev>
In-Reply-To: <148456@nixpkgs.nixlore.dev>
References: <148456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148456#issuecomment-985691421
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth we don't have anything for this yet since we're concentrating on doing the docs bit first (which in itself yields about a 40% improvement in system build time on this machine). this being a highly experimental endeavour we just haven't yet had the energy to spend on doing things that might end up rejected.

the idea was to tag each module that isn't essential with an extra toplevel key that describes properties of the modules, leading to eg
```
{ lib, config, ... }:

{
  module.enabledBy = [ "services" "theThing" "enable" ];

  options.services.theThing.enable = mkEnableOption "the thing";

  # ...
}
```

the module system imports all modules as before, but does not evaluate such optional modules except for their `enabledBy`. it then checks the resulting `options` (not `config`!) for enabler paths and adds those to the evaluation. repeat until fixed point is reached. for modules that enable other modules we'd go ahead and allow dependency declarations, eg `module.requires` to avoid unnecessary iterations. our testing has shown that module parse time is about 5% of the total instantiation time for our configuration, and if nixos modules declare their dependencies correctly we'd only have to do a single iteration to enable all necessary modules. as a test we had minimized `module-list.nix` for our config and (with the current docs build enabled) also arrived at a ~40% build time reduction.
