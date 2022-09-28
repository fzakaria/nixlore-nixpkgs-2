From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Wed, 28 Sep 2022 19:52:38 +0000
Message-ID: <192285.rc982805077@nixpkgs.nixlore.dev>
In-Reply-To: <192285.patch.6658dfbefbf4@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.patch.6658dfbefbf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r982805077
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/akkoma/pleroma-fe/default.nix b/pkgs/servers/akkoma/pleroma-fe/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    export HOME="$PWD/tmp"
> +    mkdir -p $HOME
> +
> +    yarn config --offline set yarn-offline-mirror ${lib.escapeShellArg offlineCache}
> +    fixup_yarn_lock yarn.lock
> +
> +    yarn install --offline --frozen-lockfile --ignore-platform --ignore-scripts --no-progress --non-interactive
> +    patchShebangs node_modules/

Please be more specific than the 100k files in node_modules.
