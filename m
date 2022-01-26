From: "puppe" <puppe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid regular expression breaks kresd NixOS module
Date: Wed, 26 Jan 2022 14:48:20 +0000
Message-ID: <156861.c1022268063@nixpkgs.nixlore.dev>
In-Reply-To: <156861@nixpkgs.nixlore.dev>
References: <156861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156861#issuecomment-1022268063
X-GitHub-Login: puppe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Maybe there are differences in builtins.match between Nix 2.3 and Nix 2.5.~~ I have just tested this on another host:

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"                                                                                                                                                                                                                                                                     
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.91, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335288.3ddd960a3b5"`
 - channels(martin): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

[user@system:~]$ nix repl                                                                                                                                                                                                                                                                                                      
Welcome to Nix version 2.3.16. Type :? for help.

nix-repl> builtins.match "([0-9.]+):([0-9]+)()" "127.0.0.1:53"
[ "127.0.0.1" "53" "" ]
```


**Edit**: There are differences in builtins.match between Darwin and Linux.
