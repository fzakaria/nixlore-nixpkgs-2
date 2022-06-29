From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: init at 3.1.0
Date: Wed, 29 Jun 2022 15:07:07 +0000
Message-ID: <179467.rc910037099@nixpkgs.nixlore.dev>
In-Reply-To: <179467.patch.9d7932e34994@nixpkgs.nixlore.dev>
References: <179467@nixpkgs.nixlore.dev> <179467.patch.9d7932e34994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179467#discussion_r910037099
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/fastly/default.nix b/pkgs/misc/fastly/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-Su4ZwiuI+pMoLAGhc3dWcwgcfwe5cZGTg8kEnpM4JbA=";
> +    # The git commit is part of the `fastly version` original output;
> +    # leave that output the same in nixpkgs. Use the `.git` directory
> +    # to retrieve the commit SHA, and remove the directory afterwards,
> +    # since it is not needed after that.
> +    leaveDotGit = true;
> +    postFetch = ''

We don't really need this. It's just metadata and in most packages we remove it or set the tag.
