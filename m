From: "lestephane" <lestephane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: csvkit package's csvsql is broken
Date: Mon, 08 May 2023 09:16:51 +0000
Message-ID: <93594.c1538038375@nixpkgs.nixlore.dev>
In-Reply-To: <93594@nixpkgs.nixlore.dev>
References: <93594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93594#issuecomment-1538038375
X-GitHub-Login: lestephane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still experiencing this error with csvkit 1.1.1 installed using `nix-env -i`. How come?
```
Traceback (most recent call last):
  File "/nix/store/p6iyr2a5yszfqjngdkqp6x1j4wc294aj-csvkit-1.1.1/bin/.csvsql-wrapped", line 6, in <module>
    from csvkit.utilities.csvsql import launch_new_instance
  File "/nix/store/p6iyr2a5yszfqjngdkqp6x1j4wc294aj-csvkit-1.1.1/lib/python3.10/site-packages/csvkit/utilities/csvsql.py", line 8, in <module>
    from pkg_resources import iter_entry_points
ModuleNotFoundError: No module named 'pkg_resources'
```
## Metadata
```
# nix-env -qa csvkit
csvkit-1.1.1

# nix-env -q csvkit
csvkit-1.1.1

# nix-channel --list
nixpkgs https://nixos.org/channels/nixpkgs-unstable

# nix-shell -p nix-info --run "nix-info -m"
bash: warning: setlocale: LC_ALL: cannot change locale (de_DE.UTF-8)
/nix/store/j80wcbm6bb1nsqsgmniq43rg980p27q9-bash-5.2-p15/bin/bash: warning: setlocale: LC_ALL: cannot change locale (de_DE.UTF-8)
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.0-41-generic, Ubuntu, 22.04.2 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixpkgs"`
 - channels(*scrubbed*): `""`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
```
