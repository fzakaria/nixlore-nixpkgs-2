From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] build jellyfin from source, jellyfin: 10.7.2 -> 10.7.5
Date: Sat, 24 Apr 2021 01:07:04 +0000
Message-ID: <120344.rc619558462@nixpkgs.nixlore.dev>
In-Reply-To: <120344.r643735796@nixpkgs.nixlore.dev>
References: <120344@nixpkgs.nixlore.dev> <120344.r643735796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120344#discussion_r619558462
X-GitHub-Login: SuperSandro2000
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

Can we move this into a shell file to get proper highlighting, formatting and easier shellcheck support?
