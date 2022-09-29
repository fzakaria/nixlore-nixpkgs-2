From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Thu, 29 Sep 2022 13:02:50 +0000
Message-ID: <192285.rc983515581@nixpkgs.nixlore.dev>
In-Reply-To: <192285.rc982805077@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev> <192285.rc982805077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#discussion_r983515581
X-GitHub-Login: illdefined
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

All relevant interpreters being in `PATH` and none of the binaries being installed, I’ll just remove it altogether.
