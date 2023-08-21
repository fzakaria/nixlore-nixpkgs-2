From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update/fix several python packages
Date: Mon, 21 Aug 2023 13:54:06 +0000
Message-ID: <250349.rc1300146756@nixpkgs.nixlore.dev>
In-Reply-To: <250349@nixpkgs.nixlore.dev>
References: <250349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250349#discussion_r1300146756
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textnets/default.nix b/pkgs/development/python-modules/textnets/default.nix
> @@ -63,5 +63,6 @@ buildPythonPackage rec {
>      changelog = "https://github.com/jboynyc/textnets/blob/v${version}/HISTORY.rst";
>      license = licenses.gpl3Only;
>      maintainers = with maintainers; [ jboy ];
> +    broken = lib.versionAtLeast pandas.version "2";

Upstream says that there is support for panda > 2.0 for awhile ([0.9.0](https://github.com/jboynyc/textnets/blob/v0.9.0/pyproject.toml#L27)).
