From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlang-dfmt: init at 0.15.2
Date: Thu, 15 Feb 2024 18:24:09 +0000
Message-ID: <259614.rc1491436767@nixpkgs.nixlore.dev>
In-Reply-To: <259614@nixpkgs.nixlore.dev>
References: <259614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259614#discussion_r1491436767
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/d-/d-dfmt/package.nix b/pkgs/by-name/d-/d-dfmt/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  buildFlags = [ "ldc" ];
> +
> +  preBuild = ''
> +    mkdir -p bin
> +    printf "%s" "${finalAttrs.version}" >bin/githash.txt
> +  '';
> +
> +  # Can't use make install because we give the binary a different name

We shouldn't just rename the binary as it will likely break existing scripts, etc. Having two binaries named the same is usually not a hard problem.
