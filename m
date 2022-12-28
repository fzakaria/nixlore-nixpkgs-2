From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.aiosqlite: 0.17.0 -> 0.18.0
Date: Wed, 28 Dec 2022 22:44:03 +0000
Message-ID: <208006.rc1058634488@nixpkgs.nixlore.dev>
In-Reply-To: <208006.rc1058627639@nixpkgs.nixlore.dev>
References: <208006@nixpkgs.nixlore.dev> <208006.rc1058627639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208006#discussion_r1058634488
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/unifi-protect-backup/default.nix b/pkgs/applications/backup/unifi-protect-backup/default.nix
> @@ -13,15 +15,20 @@ python3.pkgs.buildPythonApplication rec {
> [...]
> -    sed -i '/pylint/d' pyproject.toml
> -  '';
> +  pythonRelaxDeps = [
> +    "aiorun"
> +    "aiosqlite"
> +    "click"
> +    "pyunifiprotect"
> +  ];

Wow, we edit the wheel before installPhase. Slightly disgusting and unintuitive.
