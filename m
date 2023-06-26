From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/top-level: change extraDependencies from packages to paths
Date: Mon, 26 Jun 2023 10:52:29 +0000
Message-ID: <237259.rc1241998999@nixpkgs.nixlore.dev>
In-Reply-To: <237259.patch.18111335ed4e@nixpkgs.nixlore.dev>
References: <237259@nixpkgs.nixlore.dev> <237259.patch.18111335ed4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237259#discussion_r1241998999
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -61,6 +61,15 @@ checkConfigError() {
> [...]
> +# types.pathInStore
> +checkConfigOutput '"/nix/store/5lz9p8xhf89kb1c1kk6jxrzskaiygnlh-bash-5.2-p15.drv"' config.pathInStore.ok1 ./types.nix
> +checkConfigOutput '"/nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15"' config.pathInStore.ok2 ./types.nix
> +checkConfigOutput '"/nix/store/xfb3ykw9r5hpayd05sr0cizwadzq1d8q-bash-5.2-p15/bin/bash"' config.pathInStore.ok3 ./types.nix
> +checkConfigError 'A definition for option .* is not of type .path in the Nix store.. Definition values:\n\s*- In .*: ""' config.pathInStore.bad1 ./types.nix
> +checkConfigError 'A definition for option .* is not of type .path in the Nix store.. Definition values:\n\s*- In .*: "/nix/store"' config.pathInStore.bad2 ./types.nix
> +checkConfigError 'A definition for option .* is not of type .path in the Nix store.. Definition values:\n\s*- In .*: "/nix/store/"' config.pathInStore.bad3 ./types.nix
> +checkConfigError 'A definition for option .* is not of type .path in the Nix store.. Definition values:\n\s*- In .*: "/nix/store/.links"' config.pathInStore.bad4 ./types.nix

Technically "valid" but this would never be a valid store path, which I think we should consider as a condition for being in the store, from the Nix language perspective.
