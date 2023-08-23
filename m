From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] retool: init at unstable-2023-08-24
Date: Wed, 23 Aug 2023 22:39:15 +0000
Message-ID: <251042.rc1303609761@nixpkgs.nixlore.dev>
In-Reply-To: <251042.patch.510b8e62277d@nixpkgs.nixlore.dev>
References: <251042@nixpkgs.nixlore.dev> <251042.patch.510b8e62277d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251042#discussion_r1303609761
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/retool/default.nix b/pkgs/applications/misc/retool/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  # TODO: remove once this PR is merged:
> +  # https://github.com/unexpectedpanda/retool/pull/286
> +  patches = [
> +    ./encapsulate_code_in_main_retoolgui.patch
> +    ./fix_pyproject.patch
> +    # pythonRelaxDepsHook is not working for some reason
> +    ./relax_deps.patch

Found the issue, for some reason the wheel ends up with `retool-2.1.5-py3-none-any.whl` in its name instead of `retool-2.01.5-py3-none-any.whl`. Not sure why it happens, seems to be a bug in Poetry (because the version upstream is declared correctly in the `pyproject.toml` file).

This will be fixed once https://github.com/NixOS/nixpkgs/pull/248516 hits `master`, but right now it is in `staging-next`. If `staging-next` gets merged before this PR is reviewed, I can just rebase and remove this patch.
