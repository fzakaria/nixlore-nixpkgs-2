From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scipy: disable failing tests on aarch64-darwin
Date: Thu, 07 Sep 2023 11:54:50 +0000
Message-ID: <253531.rc1318495341@nixpkgs.nixlore.dev>
In-Reply-To: <253531.rc1318098439@nixpkgs.nixlore.dev>
References: <253531@nixpkgs.nixlore.dev> <253531.rc1318098439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253531#discussion_r1318495341
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -145,9 +157,31 @@ in buildPythonPackage {
> [...]
> +      if [ ! -e "$path" ]; then
> +        echo "Disabled tests path \"$path\" does not exist. Aborting"
> +        exit 1
> +      fi
> +      args+="''${args:+,}'--ignore=\"$path\"'"
> +    done
> +    args+="''${args:+,}$(printf \'%s\', "''${pytestFlagsArray[@]}")"
> +    args=''${args%,}

As well. I elaborated on the comment explaining the difference in the commit I just pushed.
