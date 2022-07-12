From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `documentation.nixos.includeAllModules = true` causes infinite recursion
Date: Tue, 12 Jul 2022 08:52:19 +0000
Message-ID: <181009.c1181498670@nixpkgs.nixlore.dev>
In-Reply-To: <181009@nixpkgs.nixlore.dev>
References: <181009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181009#issuecomment-1181498670
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still not able to reproduce the hostName error

added a comment to the gist with a config that does reproduce.

> How did you reproduce the error in the kartoffel configuration?

added `documentation.nixos.includeAllModules = true` to `kartoffel/configuration.nix` and ran `nix eval --raw .#nixosConfigurations.kartoffel.config.system.build.toplevel`

> Can you elaborate on what you mean by that?

in your case you are passing a module in through `specialArgs`, but there's a circular dependency if you fully evaluate `options` because each module argument can be sourced *either* from `specialArgs` *or* from `_module.args`. once you start strictly evaluating this construct you get a circular dependency, which breaks stuff. in the normal system build that's not a problem because it's largely not strict, but the docs build is strict in large parts of the `options` tree.

not really sure what a better way to do this is though, except not doing it. modules should all have an `enable` option that removes their entire configuration unless set, once you've got that you can import all the modules all the time (like nixos itself does) without needing specialArgs at all.
