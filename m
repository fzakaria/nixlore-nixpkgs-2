From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karma: init at 0.108
Date: Thu, 22 Sep 2022 13:57:17 +0000
Message-ID: <191922.rc977691238@nixpkgs.nixlore.dev>
In-Reply-To: <191922.patch.2349e39ee489@nixpkgs.nixlore.dev>
References: <191922@nixpkgs.nixlore.dev> <191922.patch.2349e39ee489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191922#discussion_r977691238
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/karma/generate-dependencies.sh b/pkgs/servers/monitoring/karma/generate-dependencies.sh
> @@ -0,0 +1,28 @@
> [...]
> +/usr/bin/env wget -O ./package.json https://raw.githubusercontent.com/prymitive/karma/$version/ui/package.json
> +
> +/usr/bin/env sed -i -e 's/"name": "ui",/"name": "karma-ui",/g' ./package.json
> +/usr/bin/env sed -i -e 's/"name": "ui",/"name": "karma-ui",/g' ./package-lock.json
> +
> +node2nix --development -l ./package-lock.json -i ./package.json -o ./node-packages.nix -c ./node-composition.nix -e ./node-env.nix
> +
> +/usr/bin/env sed -i -e 's/nodejs-12_x/nodejs-18_x/g' ./node-composition.nix

```suggestion
wget -O ./package-lock.json https://raw.githubusercontent.com/prymitive/karma/$version/ui/package-lock.json
wget -O ./package.json https://raw.githubusercontent.com/prymitive/karma/$version/ui/package.json

sed -i -e 's/"name": "ui",/"name": "karma-ui",/g' ./package.json
sed -i -e 's/"name": "ui",/"name": "karma-ui",/g' ./package-lock.json

node2nix --development -l ./package-lock.json -i ./package.json -o ./node-packages.nix -c ./node-composition.nix -e ./node-env.nix

sed -i -e 's/nodejs-12_x/nodejs-18_x/g' ./node-composition.nix
```
