From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marp-cli: init at 3.1.0
Date: Wed, 26 Jul 2023 11:34:38 +0000
Message-ID: <244504.rc1274827844@nixpkgs.nixlore.dev>
In-Reply-To: <244504.patch.9f9c11e6daca@nixpkgs.nixlore.dev>
References: <244504@nixpkgs.nixlore.dev> <244504.patch.9f9c11e6daca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244504#discussion_r1274827844
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/marp/default.nix b/pkgs/tools/typesetting/marp/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "marp-cli";
> +    rev = "v${version}";
> +    sha256 = "2TsiHv598uxbns8CAz5mljSsFU3gFuHaZpBaaE2KMkE=";
> +  };
> +
> +  packageJSON = ./package.json;
> +  yarnLock = ./yarn.lock;
> +  yarnNix = ./yarn.nix;

You can actually get by without `yarn.lock` or `yarn.nix` (which are large-ish files) via something like this:

```suggestion
  offlineCache = fetchYarnDeps {
    yarnLock = "${src}/yarn.lock";
    hash = "sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=";
  };
```
