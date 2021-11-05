From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hadolint: patch to permit our language-docker version
Date: Fri, 05 Nov 2021 09:46:43 +0000
Message-ID: <144725.rc743517124@nixpkgs.nixlore.dev>
In-Reply-To: <144725.patch.64a5e322cb8c@nixpkgs.nixlore.dev>
References: <144725@nixpkgs.nixlore.dev> <144725.patch.64a5e322cb8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144725#discussion_r743517124
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2061,4 +2056,11 @@ EOT
> [...]
>    });
>  
> +  # 2021-11-05: patch to permit our language-docker version
> +  # This is based on c931c0a9689cd6dff4d2083fa002414c1f08a586 from
> +  # language-docker upstream
> +  hadolint = appendPatch (super.hadolint.override {
> +    language-docker = self.language-docker_10_3_0;
> +  }) ./patches/hadolint-language-docker-bump.patch;

Would you be able to get this with `fetchpatch`?
