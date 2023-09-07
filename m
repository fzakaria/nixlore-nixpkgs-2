From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scipy: disable failing tests on aarch64-darwin
Date: Thu, 07 Sep 2023 05:26:24 +0000
Message-ID: <253531.rc1318098292@nixpkgs.nixlore.dev>
In-Reply-To: <253531.patch.422ef0420f6f@nixpkgs.nixlore.dev>
References: <253531@nixpkgs.nixlore.dev> <253531.patch.422ef0420f6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253531#discussion_r1318098292
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -145,9 +157,31 @@ in buildPythonPackage {
> [...]
> +    for path in ''${disabledTestPaths[@]}; do
> +      if [ ! -e "$path" ]; then
> +        echo "Disabled tests path \"$path\" does not exist. Aborting"
> +        exit 1
> +      fi
> +      args+="''${args:+,}'--ignore=\"$path\"'"
> +    done
> +    args+="''${args:+,}$(printf \'%s\', "''${pytestFlagsArray[@]}")"

As well as this.
