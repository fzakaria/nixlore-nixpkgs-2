From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update/fix several python packages
Date: Mon, 21 Aug 2023 14:47:23 +0000
Message-ID: <250349.rc1300218461@nixpkgs.nixlore.dev>
In-Reply-To: <250349.rc1300146756@nixpkgs.nixlore.dev>
References: <250349@nixpkgs.nixlore.dev> <250349.rc1300146756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250349#discussion_r1300218461
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textnets/default.nix b/pkgs/development/python-modules/textnets/default.nix
> @@ -63,5 +63,6 @@ buildPythonPackage rec {
>      changelog = "https://github.com/jboynyc/textnets/blob/v${version}/HISTORY.rst";
>      license = licenses.gpl3Only;
>      maintainers = with maintainers; [ jboy ];
> +    broken = lib.versionAtLeast pandas.version "2";

Indeed ! I updated the package instead (however it doesn't build because of broken `tensorflow` dependency.
