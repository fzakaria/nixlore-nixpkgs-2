From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] woodpecker-{agent,cli,server}: init at 0.15.3
Date: Wed, 22 Jun 2022 10:27:00 +0000
Message-ID: <178441.rc903565837@nixpkgs.nixlore.dev>
In-Reply-To: <178441.patch.bc7c0c919d35@nixpkgs.nixlore.dev>
References: <178441@nixpkgs.nixlore.dev> <178441.patch.bc7c0c919d35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178441#discussion_r903565837
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/woodpecker/frontend.nix b/pkgs/development/tools/continuous-integration/woodpecker/frontend.nix
> @@ -0,0 +1,37 @@
> [...]
> +mkYarnPackage {
> +  pname = "woodpecker-frontend";
> +  inherit version;
> +
> +  src = "${src}/web";
> +
> +  packageJSON = ./woodpecker-package.json;
> +  yarnLock = "${src}/web/yarn.lock";

```suggestion
  offlineCache = fetchYarnDeps {
    yarnLock = "${src}/web/yarn.lock";
    sha256 = yarnSha256;
  };
```
