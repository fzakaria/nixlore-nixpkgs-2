From: "jkozak" <jkozak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clarify that nixos-rebuild's --target-host doesn't cause cross compilation
Date: Sat, 02 Apr 2022 17:11:14 +0000
Message-ID: <166838.c1086680585@nixpkgs.nixlore.dev>
In-Reply-To: <166838@nixpkgs.nixlore.dev>
References: <166838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166838#issuecomment-1086680585
X-GitHub-Login: jkozak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running on the `x86_64`:
```console
jia:~/nixos$ /nix/store/qdd3z2mwkyb9mmqchhsb3k696wbk8sb5-nixos-system-standus-21.11.336755.efea022d6fe/bin/switch-to-configuration
Usage: /nix/store/qdd3z2mwkyb9mmqchhsb3k696wbk8sb5-nixos-system-standus-21.11.336755.efea022d6fe/bin/switch-to-configuration [switch|boot|test]

switch:       make the configuration the boot default and activate now
boot:         make the configuration the boot default
test:         activate the configuration, but don't make it the boot default
dry-activate: show what would be done if this configuration were activated
```

and on the `i686`:
```console
[jk@standus:~]$ /nix/store/qdd3z2mwkyb9mmqchhsb3k696wbk8sb5-nixos-system-standus-21.11.336755.efea022d6fe/bin/switch-to-configuration
/nix/store/qdd3z2mwkyb9mmqchhsb3k696wbk8sb5-nixos-system-standus-21.11.336755.efea022d6fe/bin/switch-to-configuration: line 3: use: command not found
/nix/store/qdd3z2mwkyb9mmqchhsb3k696wbk8sb5-nixos-system-standus-21.11.336755.efea022d6fe/bin/switch-to-configuration: line 4: use: command not found
/nix/store/qdd3z2mwkyb9mmqchhsb3k696wbk8sb5-nixos-system-standus-21.11.336755.efea022d6fe/bin/switch-to-configuration: line 5: syntax error near unexpected token `('
/nix/store/qdd3z2mwkyb9mmqchhsb3k696wbk8sb5-nixos-system-standus-21.11.336755.efea022d6fe/bin/switch-to-configuration: line 5: `use File::Path qw(make_path);'
```

the shebang for `switch-to-configutation` is:
```
#! /nix/store/4lfqnjvn4xm9nsm5mw78lvv31qmpjx1d-perl-5.34.0-env/bin/perl
```

and running that binary on the `i686` gives:
```console
[jk@standus:~]$ /nix/store/4lfqnjvn4xm9nsm5mw78lvv31qmpjx1d-perl-5.34.0-env/bin/perl -h
/nix/store/4lfqnjvn4xm9nsm5mw78lvv31qmpjx1d-perl-5.34.0-env/bin/perl: line 3: /nix/store/j4gm826s1ajlnqifayprzm528kjnznw2-perl-5.34.0/bin/perl: cannot execute binary file: Exec format error
/nix/store/4lfqnjvn4xm9nsm5mw78lvv31qmpjx1d-perl-5.34.0-env/bin/perl: line 3: /nix/store/j4gm826s1ajlnqifayprzm528kjnznw2-perl-5.34.0/bin/perl: Success

```
the same binary behaves as expected on the `x86_64` (prints `perl` help)
so it's trying to use an `x86_64` binary on an `i686`?
