From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild switch fails when targeting aarch64 from x86 machines
Date: Wed, 05 Nov 2025 15:16:46 +0000
Message-ID: <177873.c3491822712@nixpkgs.nixlore.dev>
In-Reply-To: <177873@nixpkgs.nixlore.dev>
References: <177873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177873#issuecomment-3491822712
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably make `--fast` the default behavior.
> 
> Building the new Nix first might have made more sense in the early days, but for the past decade or so, Nixpkgs has required a lenient minimum version, so there shouldn't be a need to update Nix _before_ building and switching, unless the configuration expression was already updated to use new features. It doesn't even truly work for the store layer / daemon when using `nixos-rebuild build` without `sudo`, nor does it work for remote builders, and it's unaware of the deployer host type (this issue).

`nixos-rebuild-ng` doesn't even build a new `nix` nowadays and there is no plan to implement this exactly because of those reasons.

Will close this issue, `nixos-rebuild-ng` still tries to build itself and re-exec, but in case the exec fails (and this is the case when you're using `--target-host` that is different from the host machine) it will fallback to use the current version of `nixos-rebuild-ng` instead of simply failing. So I think it is safe to close this issue.
