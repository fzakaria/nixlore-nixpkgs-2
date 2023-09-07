From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scipy: disable failing tests on aarch64-darwin
Date: Thu, 07 Sep 2023 11:36:59 +0000
Message-ID: <253531.rc1318478006@nixpkgs.nixlore.dev>
In-Reply-To: <253531.rc1318098213@nixpkgs.nixlore.dev>
References: <253531@nixpkgs.nixlore.dev> <253531.rc1318098213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253531#discussion_r1318478006
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -145,9 +157,31 @@ in buildPythonPackage {
> [...]
> +    fi
> +
> +    for path in ''${disabledTestPaths[@]}; do
> +      if [ ! -e "$path" ]; then
> +        echo "Disabled tests path \"$path\" does not exist. Aborting"
> +        exit 1
> +      fi
> +      args+="''${args:+,}'--ignore=\"$path\"'"

They need to be because scipy invokes pytest indirectly, so the arguments need to be a Python list instead of a space-separated string passed on the command-line.
