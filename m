From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.progressbar2: fix build
Date: Tue, 22 Dec 2020 18:23:19 +0000
Message-ID: <107414.rc547433640@nixpkgs.nixlore.dev>
In-Reply-To: <107414.rc547425121@nixpkgs.nixlore.dev>
References: <107414@nixpkgs.nixlore.dev> <107414.rc547425121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107414#discussion_r547433640
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/progressbar2/default.nix b/pkgs/development/python-modules/progressbar2/default.nix
> @@ -23,17 +15,19 @@ buildPythonPackage rec {
> [...]
> +
> +  # depends on unmaintained pytest-pep8
> +  # https://github.com/WoLpH/python-progressbar/issues/241
> +  doCheck = false;
> +
> +  pythonImportsCheck = [
> +    "progressbar"
> +    "progressbar.shortcuts"

it does actually
