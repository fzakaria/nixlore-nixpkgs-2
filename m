From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmfakecloud: build the web ui
Date: Sun, 04 Sep 2022 12:46:33 +0000
Message-ID: <189639.rc962308378@nixpkgs.nixlore.dev>
In-Reply-To: <189639.patch.b3b5eced13b0@nixpkgs.nixlore.dev>
References: <189639@nixpkgs.nixlore.dev> <189639.patch.b3b5eced13b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189639#discussion_r962308378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/rmfakecloud/default.nix b/pkgs/servers/rmfakecloud/default.nix
> @@ -1,21 +1,42 @@
> [...]
> +    cd ~/ui
> +    yarn config --offline set yarn-offline-mirror ${yarnOfflineCache}
> +    yarn install --offline --frozen-lockfile --ignore-engines --ignore-scripts --no-progress
> +    patchShebangs ~/ui/node_modules
> +    export PATH=~/ui/node_modules/.bin:$PATH
> +    ~/ui/node_modules/.bin/react-scripts build
> +    mkdir -p $out
> +    cd ~

Can we use relative directories or $HOME instead of tilde?
