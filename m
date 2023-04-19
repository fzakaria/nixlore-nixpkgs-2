From: "gilacost" <gilacost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _1password/_1password-gui ssh key support on NixOs (Gnome). 22.11
Date: Wed, 19 Apr 2023 23:06:42 +0000
Message-ID: <222991.c1515492273@nixpkgs.nixlore.dev>
In-Reply-To: <222991@nixpkgs.nixlore.dev>
References: <222991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/222991#issuecomment-1515492273
X-GitHub-Login: gilacost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I try that as you can see in this [commit](https://github.com/gilacost/dot-files/commit/115649033d88e6e16d5855bce17d30a8acf9dffc). But it does not work.
I have this output:
```bash
warning: Git tree '/Users/pepo/Repos/dot-files' is dirty
building the system configuration...
warning: Git tree '/Users/pepo/Repos/dot-files' is dirty
error:
       … while evaluating the attribute 'config.system.build.toplevel'

         at /nix/store/pl7d0gqmhawmywqbvvjl2vm0bsjlad20-source/lib/modules.nix:350:9:

          349|         options = checked options;
          350|         config = checked (removeAttrs config [ "_module" ]);
             |         ^
          351|         _module = checked (config._module);

       … while calling the 'seq' builtin

         at /nix/store/pl7d0gqmhawmywqbvvjl2vm0bsjlad20-source/lib/modules.nix:350:18:

          349|         options = checked options;
          350|         config = checked (removeAttrs config [ "_module" ]);
             |                  ^
          351|         _module = checked (config._module);

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: The option `programs._1password' does not exist. Definition values:
       - In `<unknown-file>':
           {
             enable = true;
           }
warning: Git tree '/Users/pepo/Repos/dot-files' is dirty
building the system configuration...
warning: Git tree '/Users/pepo/Repos/dot-files' is dirty
error: cached failure of attribute 'darwinConfigurations.swamp.system'
```For some reason `programs._1password` is not there, I tried to update both flake inputs and home.stateVersion to 2.11 but It does not work, I have absolutely no clue of what is going on 🥲
