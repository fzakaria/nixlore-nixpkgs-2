From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Tue, 02 Jun 2026 01:39:08 +0000
Message-ID: <230623.c4597950652@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-4597950652
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gcc` gets updated during the rebase from 2024 to 2026, this causes the compilation to fail due to warning becoming errors.

Rebasing the PR branch on latest Nixpkgs, breaks the compilation that is working with Nixpkgs (from May 2024 most likely using `gcc13` or `gcc12`).

We cannot reuse `gcc12` because it has been removed and is unmaintained/deprecated from Nixpkgs.

`gcc14` :
```makefile
libtool: compile:  gcc -c -I. -I../src -fPIC -D_GNU_SOURCE -D_REENTRANT -O3 ../src/env/env_backup.c  -fPIC -DPIC -o .libs/env_backup.o
../src/env/env_config.c:77:49: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(DB_ENV *, const char *)' {aka 'int (*)(struct __db_env *, con]
   77 |     { "add_data_dir",           CFG_DIR,        __env_add_data_dir      },
      |                                                 ^~~~~~~~~~~~~~~~~~
../src/env/env_config.c:77:49: note: (near initialization for 'config_descs[0].func')
In file included from ./db_int.h:1291,
```
`gcc13` :
```makefile
../src/env/env_config.c:77:49: error: initialization of 'int (*)(void)' from incompatible pointer type 'int (*)(DB_ENV *, const char *)' {aka 'int (*)(struct __db_env *, con]
   77 |     { "add_data_dir",           CFG_DIR,        __env_add_data_dir      },
      |                                                 ^~~~~~~~~~~~~~~~~~
../src/env/env_config.c:77:49: note: (near initialization for 'config_descs[0].func')
```
Here is my current working repository branch :
https://github.com/AkechiShiro/nixpkgs/tree/wazuh-agent-pre-rebase

I think this is way harder than I previously thought, the proper way forward would be to update everything to the latest version upstream, see if that fixes compilation issues (introduces new issues too possibly), then upgrade the agent as well to a version with `journald` support.

Note for everyone involved here :

LLMs would most likely never be able to fix it.

Sources used :
- https://github.com/paulvictor/wazuh.nix/blob/main/modules/wazuh-agent/generate-agent-config.nix
- https://github.com/NixOS/nixpkgs/compare/master...V3ntus:nixpkgs:wazuh-agent-pre-rebase
- https://github.com/NixOS/nixpkgs/compare/master...V3ntus:nixpkgs:wazuh-agent

Finally for a workaround waiting for all the packages to be well polished and ready : https://gitlab.esiea.fr/socme/socme-node/-/blob/main/default-config/wazuh.nix?ref_type=heads, I advise people to look at this Nix docker definition for running Wazuh (server), for the agent, there is also the flake module here : https://github.com/paulvictor/wazuh.nix/blob/main/modules/wazuh-agent

I'll attempt to update the whole Wazuh derivation to latest version, so compilation issues are no longer showing up, first, I think this will break the functionality of the agent, but it should be possible to fix it.
