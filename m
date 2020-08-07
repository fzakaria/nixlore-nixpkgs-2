From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hercules-ci-agent: init
Date: Fri, 07 Aug 2020 07:23:06 +0000
Message-ID: <94804.rc466867504@nixpkgs.nixlore.dev>
In-Reply-To: <94804.rc466600234@nixpkgs.nixlore.dev>
References: <94804@nixpkgs.nixlore.dev> <94804.rc466600234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94804#discussion_r466867504
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hercules-ci-agent/deploy-keys.nix b/nixos/modules/services/continuous-integration/hercules-ci-agent/deploy-keys.nix
> @@ -0,0 +1,73 @@
> +{ config, lib, options, pkgs, ... }:

> I find this "mispattern" position rather disappointing. Hercules CI users are expecting this high-level behavior from the out-of-tree module now. Do I really have to bother them to needlessly think about those details again? It seems like a step backwards.

There's currently no in-tree module using `deployment.keys`, and "it worked that way in an out-of-tree module" isn't really a justification by itself IMHO. Often things need to be refactored when sent mainline, to be more consistent with how things are done there.

Having the module reading secrets from a specific path by default (which is documented in the description and release notes/migration guide) seems less of a problem than using an option that isn't even documented in `man configuration.nix` and fails `nixos-rebuild`, when setting it on the machine:

```
error: The option `deployment' defined in `/etc/nixos/configuration.nix' does not exist.
(use '--show-trace' to show detailed location information)
```

Also, relying on things provided by nixops, or reading stuff from inside nixops has proven to be super painful. (See https://github.com/NixOS/nixops/pull/1156 and linked issues for details).

I assume people currently using the out-of-tree module need to do some sort of migration anyways (at least stop importing the out-of-tree module), so doing some more cleanup on the way shouldn't hurt.
