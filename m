From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetch-scm: init at v0.1.5
Date: Thu, 23 Mar 2023 18:35:45 +0000
Message-ID: <222409.rc1146660264@nixpkgs.nixlore.dev>
In-Reply-To: <222409.rc1146561943@nixpkgs.nixlore.dev>
References: <222409@nixpkgs.nixlore.dev> <222409.rc1146561943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222409#discussion_r1146660264
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fetch-scm/default.nix b/pkgs/tools/misc/fetch-scm/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +      tail -n +5 ${file} > ${pkg}
> +      # replace with new one
> +      shebang="#!${guile.outPath}/bin/guile \\
> +      --no-auto-compile -e main -s
> +      !#
> +      "
> +      echo "$shebang$(cat ${pkg})" > ${pkg}
> +      install -Dm755 -t $out/bin ${pkg}

I think `fetch.scm` is a fine name, but fair enough
