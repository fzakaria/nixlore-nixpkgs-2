From: "NukaDuka" <NukaDuka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Sun, 02 Oct 2022 05:29:24 +0000
Message-ID: <191922.rc985181254@nixpkgs.nixlore.dev>
In-Reply-To: <191922.rc984501447@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.rc984501447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r985181254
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

Ah, we're in luck, somebody pushed this 4 days ago https://github.com/NixOS/nixpkgs/commit/07b207c5e9a47b640fe30861c9eedf419c38dce0#diff-8713b31dda472d6b3b0d2129c99c7d5eb494a0e438d26f1c853750b1ac515c19
