From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git-chglog: 0.9.1 -> 0.14.2
Date: Thu, 22 Apr 2021 00:22:51 +0000
Message-ID: <120097.rc617978813@nixpkgs.nixlore.dev>
In-Reply-To: <120097.patch.36775f7b653a@nixpkgs.nixlore.dev>
References: <120097@nixpkgs.nixlore.dev> <120097.patch.36775f7b653a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120097#discussion_r617978813
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-chglog/default.nix b/pkgs/applications/version-management/git-and-tools/git-chglog/default.nix
> @@ -1,18 +1,27 @@
> [...]
> +
> +  buildPhase = ''
> +    VERSION=${version} make build
> +  '';
> +
> +  installPhase = ''
> +    install -Dm0755 git-chglog $out/bin/git-chglog
> +    ./git-chglog --version

Please move that into a checkPhase.
