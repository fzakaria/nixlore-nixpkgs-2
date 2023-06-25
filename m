From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.micawber: 0.5.4 -> 0.5.5
Date: Sun, 25 Jun 2023 21:30:58 +0000
Message-ID: <239664.rc1241294547@nixpkgs.nixlore.dev>
In-Reply-To: <239664.rc1241262284@nixpkgs.nixlore.dev>
References: <239664@nixpkgs.nixlore.dev> <239664.rc1241262284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239664#discussion_r1241294547
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/micawber/default.nix b/pkgs/development/python-modules/micawber/default.nix
> @@ -1,19 +1,29 @@
> [...]
>  
>  buildPythonPackage rec {
>    pname = "micawber";
> -  version = "0.5.4";
> +  version = "0.5.5";
> +  format = "setuptools";
> +
> +  disabled = pythonOlder "3.7";

Python 3.7 will be EOL two days. The module might work with Python 2.6 but I highly doubt that somebody will confirm it for a Python release that was retired almost a decade ago. Also, upstream only run their CI against supported [Python releases](https://github.com/coleifer/micawber/blob/master/.github/workflows/tests.yaml#L10).
