From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Fri, 30 Sep 2022 12:01:52 +0000
Message-ID: <191922.rc984517822@nixpkgs.nixlore.dev>
In-Reply-To: <191922.rc984501447@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.rc984501447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r984517822
X-GitHub-Login: NukaDuka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/karma/generate-dependencies.sh b/pkgs/servers/monitoring/karma/generate-dependencies.sh
> @@ -0,0 +1,27 @@
> [...]
> +wget -O ./package.json https://raw.githubusercontent.com/prymitive/karma/v$version/ui/package.json
> +
> +sed -i -e 's/"name": "ui",/"name": "karma-ui",/g' ./package.json
> +sed -i -e 's/"name": "ui",/"name": "karma-ui",/g' ./package-lock.json
> +
> +node2nix --development -l ./package-lock.json -i ./package.json -o ./node-packages.nix -c ./node-composition.nix -e ./node-env.nix
> +
> +sed -i -e 's/nodejs-12_x/nodejs-18_x/g' ./node-composition.nix

nodejs-18 support hasn't made it to release yet, the latest stable version (1.11) only supports versions through nodejs-16.  Should I try building the deps with a development version of node2nix or wait for 1.12 to release?
