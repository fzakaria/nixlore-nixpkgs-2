From: "jojosch" <jojosch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] build jellyfin from source, jellyfin: 10.7.2 -> 10.7.5
Date: Sat, 24 Apr 2021 07:40:36 +0000
Message-ID: <120344.rc619605470@nixpkgs.nixlore.dev>
In-Reply-To: <120344.rc619558462@nixpkgs.nixlore.dev>
References: <120344@nixpkgs.nixlore.dev> <120344.rc619558462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120344#discussion_r619605470
X-GitHub-Login: jojosch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyfin/server-generic.nix b/pkgs/servers/jellyfin/server-generic.nix
> @@ -0,0 +1,216 @@
> [...]
> +        sha256 = "$pkg_sha256";
> +      })
> +    EOF
> +    done < <(find ./nuget_tmp.packages -name '*.nuspec' | sort)
> +    echo "]" >>"$deps_file"
> +
> +    popd
> +    rm -r "$src"

I've moved the update logic to separate shell scripts. Also fixed some warnings from `shellcheck`.

~~I've added some arguments for the needed variables, which i pass from the `passthru.updateScript` to the shell scripts.~~ not needed anymore.
