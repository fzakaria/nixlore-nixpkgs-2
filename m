From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve error handling for nixos-rebuild
Date: Mon, 22 Apr 2024 21:39:31 +0000
Message-ID: <248572.c2070998096@nixpkgs.nixlore.dev>
In-Reply-To: <248572@nixpkgs.nixlore.dev>
References: <248572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248572#issuecomment-2070998096
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I'm triaging issues, and noticed this one. Sorry it took a while until someone answered.

This is a fundamental issue from how `NIX_PATH` is handled within Nix, and can't be "fixed" here, especially since the issue is not part of `nixos-rebuild`.

`-I` is basically a shortcut to appending to `$NIX_PATH` in-situ. `nixos-rebuild` directly passes the values down to `nix-build`.

NOTE: *Now, I'll continue with `nix repl`, but you should know that it acts exactly like `nix-build` would here.*

The values in `NIX_PATH` are not "arguments" provided to the evaluation, as in they are not passed as a function input.
```
 $ nix repl -I some=bogus -I other=wrong
Welcome to Nix 2.18.2. Type :? for help.

nix-repl>  
```
At this point, no expression has been evaluated yet. Those values though are "ambiantly" available in an impure Nix evaluation.
```
nix-repl> :p builtins.nixPath
[ { path = "bogus"; prefix = "some"; } { path = "wrong"; prefix = "other"; } { path = "/etc/system-channels"; prefix = ""; } { path = "/etc/nixos/configuration.nix"; prefix = "nixos-config"; } ]
```
Though they are normally assumed to be used with the angled-brackets syntax:
```
nix-repl> <nixos-config>      
/etc/nixos/configuration.nix

nix-repl> builtins.typeOf <nixos-config>
"path"
```
Here's what happens though if a bogus entry is requested:
```
nix-repl> <some>
warning: Nix search path entry 'bogus' does not exist, ignoring
error:
       … while calling the 'findFile' builtin

         at «string»:1:1:

            1| <some>
             | ^

       error: file 'some' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «none»:0: (source not available)
```
So, for any error to be thrown, with the environment-variable-like design here, it all values would need to be attempted to be accessed. This would take a long time. Especially since entries unused shouldn't affect the evaluation.

Hopefully this properly explains why this can't be resolved as such.

* * *

With that said, IMO, though, this shows that *relying on* the use of `NIX_PATH` to provide a location to a configuration file is the wrong way to handle this. It may be wise to add a `--file` (or similar) flag that handles that, abstracting away the `NIX_PATH` pains  when building an arbitrary configuration. Though I'm unsure if this can be done with the current design.
