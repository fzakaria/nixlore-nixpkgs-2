From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Draupnir: init at 1.85.1
Date: Wed, 29 Nov 2023 17:14:53 +0000
Message-ID: <222939.rc1409625837@nixpkgs.nixlore.dev>
In-Reply-To: <222939.rc1402677527@nixpkgs.nixlore.dev>
References: <222939@nixpkgs.nixlore.dev> <222939.rc1402677527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222939#discussion_r1409625837
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/draupnir/default.nix b/pkgs/servers/draupnir/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  ];
> +  offlineCache = fetchYarnDeps {
> +    yarnLock = src + "/yarn.lock";
> +    # nix hash file yarn.lock
> +    hash = "sha256-j4xiEP54b7nn+bKkTUemwFNpA7s8DlsYnYX4KZgUhHU=";
> +  };
> +  yarnLock = src + "/yarn.lock";
> +  packageJSON = src + "/package.json";

Seems like importing package.json was sufficient. The lockfile would be a different story, since it is quite large.
