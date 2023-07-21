From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: add `upgradeFrom` option
Date: Fri, 21 Jul 2023 18:04:14 +0000
Message-ID: <237838.rc1270948631@nixpkgs.nixlore.dev>
In-Reply-To: <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
References: <237838@nixpkgs.nixlore.dev> <237838.patch.73f69a43198d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237838#discussion_r1270948631
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-upgrade.nix b/nixos/tests/postgresql-upgrade.nix
> @@ -0,0 +1,144 @@
> [...]
> +
> +          upgradeFrom.package = start;
> +
> +          upgradeFrom.settings = {
> +            link = true;
> +            # Test listOf settings
> +            old-options = lib.cli.toGNUCommandLine { } {
> +              d = 3;

Would you mind adding an explanatory comment what this is precisely doing (i.e. the flag itself here)?
