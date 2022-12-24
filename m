From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] New python packages batch
Date: Sat, 24 Dec 2022 02:14:19 +0000
Message-ID: <207420.rc1056715013@nixpkgs.nixlore.dev>
In-Reply-To: <207420.patch.342848bb5922@nixpkgs.nixlore.dev>
References: <207420@nixpkgs.nixlore.dev> <207420.patch.342848bb5922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207420#discussion_r1056715013
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-playwright/default.nix b/pkgs/development/python-modules/pytest-playwright/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  propagatedBuildInputs = [ playwright pytest pytest-base-url python-slugify ];
> +
> +  # Most of the tests rely on network access, or on unavailable browsers such as
> +  # msedge, chrome or webkit
> +  # If you want to setup tests, you’ll need to set
> +  # export PLAYWRIGHT_BROWSERS_PATH=${playwright.browsers}
> +  # in preCheck

Please set this. It won't have any effect as long doCheck is false.
