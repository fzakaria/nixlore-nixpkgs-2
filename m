From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Sun, 02 Oct 2022 05:30:21 +0000
Message-ID: <191922.rc985181322@nixpkgs.nixlore.dev>
In-Reply-To: <191922.rc984501447@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.rc984501447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r985181322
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

I'll build the latest node2nix and generate the deps from there.
