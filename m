From: "SimonBrandner" <SimonBrandner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [AMDGPU/Mesa] Wrong primary adapter with dual GPU setup?
Date: Sat, 20 Apr 2024 18:27:25 +0000
Message-ID: <228586.c2067749978@nixpkgs.nixlore.dev>
In-Reply-To: <228586@nixpkgs.nixlore.dev>
References: <228586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-2067749978
X-GitHub-Login: SimonBrandner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempting to do what @abmantis suggested doesn't seem to work for me: 
```
warning: Git tree '/home/simon/Data1/GIT/Other/dotfiles' is dirty
building the system configuration...
warning: Git tree '/home/simon/Data1/GIT/Other/dotfiles' is dirty
error:
       … while calling the 'head' builtin

         at /nix/store/ngm8a5avsnfk266jha4j5xy93xfhjasf-source/lib/attrsets.nix:922:11:

          921|         || pred here (elemAt values 1) (head values) then
          922|           head values
             |           ^
          923|         else

       … while evaluating the attribute 'value'

         at /nix/store/ngm8a5avsnfk266jha4j5xy93xfhjasf-source/lib/modules.nix:807:9:

          806|     in warnDeprecation opt //
          807|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          808|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: function 'anonymous lambda' called with unexpected argument 'wlroots'

       at /nix/store/piwmiada5ld0vjs7ilpxd8rvm0fvmrfi-source/nix/default.nix:1:1:

            1| {
             | ^
            2|   lib,
```

I suspect it's related to: https://github.com/hyprwm/Hyprland/commit/d8d0d3b20bdb4e4320989349dacd6deb17cfb619

Does anyone know how to fix this?
