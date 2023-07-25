From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers/scripts/instantiate-constitutents.sh: init
Date: Tue, 25 Jul 2023 22:31:19 +0000
Message-ID: <221540.rc1274180886@nixpkgs.nixlore.dev>
In-Reply-To: <221540.rc1274156348@nixpkgs.nixlore.dev>
References: <221540@nixpkgs.nixlore.dev> <221540.rc1274156348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221540#discussion_r1274180886
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/instantiate-constitutents.sh b/maintainers/scripts/instantiate-constitutents.sh
> @@ -0,0 +1,44 @@
> [...]
> +#  $2   = attribute within $1, which should be a Hydra job attrset (i.e. has a .constituents attribute)
> +#  $3   = additional arguments for nix-instantiate, such as 'system = "aarch64-linux";'
> +
> +# Example:
> +#   make -j32 -f <(instantiate-constitutents.sh '<nixpkgs/nixos/release-small.nix>' tested 'supportedSystems = ["x86_64-linux"];')
> +
> +if [ ! "$#" -eq 3 ]; then
> +    cat << EOF

Makes the heredoc be treated literally. Otherwise the backticks would be interpreted as command substitutions
