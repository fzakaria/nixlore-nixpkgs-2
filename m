From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang: add updateScript and update versions
Date: Fri, 09 Apr 2021 00:34:30 +0000
Message-ID: <118831.rc610234380@nixpkgs.nixlore.dev>
In-Reply-To: <118831.patch.be8d304b836c@nixpkgs.nixlore.dev>
References: <118831@nixpkgs.nixlore.dev> <118831.patch.be8d304b836c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118831#discussion_r610234380
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
> @@ -103,6 +105,26 @@ in stdenv.mkDerivation ({
> [...]
> +        nixpkgs="$(git rev-parse --show-toplevel)"
> +        nix_file="$nixpkgs/pkgs/development/interpreters/erlang/R${major}.nix"
> +        update-source-version ${baseName}R${major} "$latest" --version-key=version --print-changes --file="$nix_file"
> +      else
> +        echo "${baseName}R${major} is already up-to-date"
> +      fi
> +    '';
> +  };

Thanks for this! I did not test it.
