From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fabs: new package
Date: Tue, 11 Apr 2023 11:58:39 +0000
Message-ID: <220370.rc1162708505@nixpkgs.nixlore.dev>
In-Reply-To: <220370.patch.2e83fbc30a00@nixpkgs.nixlore.dev>
References: <220370@nixpkgs.nixlore.dev> <220370.patch.2e83fbc30a00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220370#discussion_r1162708505
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/fabs/default.nix b/pkgs/tools/backup/fabs/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    perl
> +  ];
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    alembic
> +    dateutil

This is an alias to `python-dateutil` and using it breaks eval without aliases enabled.

Fix included in #225732.
