From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unit: Expose PHP expressions used so it can easily be accessed for configs
Date: Sun, 31 May 2020 14:09:12 +0000
Message-ID: <89224.rc432951012@nixpkgs.nixlore.dev>
In-Reply-To: <89224.patch.a4bf2cc16660@nixpkgs.nixlore.dev>
References: <89224@nixpkgs.nixlore.dev> <89224.patch.a4bf2cc16660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89224#discussion_r432951012
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/web-servers/unit-php.nix b/nixos/tests/web-servers/unit-php.nix
> @@ -23,7 +23,10 @@ in {
>                "user": "testuser",
>                "group": "testgroup",
>                "root": "${testdir}/www",
> -              "index": "info.php"
> +              "index": "info.php",
> +              "options": {
> +                "file": "${pkgs.unit.usedPhp74}/lib/php.ini"

You can reference the ini file with the `phpIni` attribute, which should be more future proof.
