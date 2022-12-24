From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/haskell: fix regenerate-transitive-broken
Date: Sat, 24 Dec 2022 12:13:21 +0000
Message-ID: <207540.rc1056808181@nixpkgs.nixlore.dev>
In-Reply-To: <207540.patch.755d5259c7ab@nixpkgs.nixlore.dev>
References: <207540@nixpkgs.nixlore.dev> <207540.patch.755d5259c7ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207540#discussion_r1056808181
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh b/maintainers/scripts/haskell/regenerate-transitive-broken-packages.sh
> @@ -12,4 +12,4 @@ dont-distribute-packages:
>  EOF
>  
>  echo "Regenerating list of transitive broken packages ..."
> -echo -e $(nix-instantiate --eval --strict maintainers/scripts/haskell/transitive-broken-packages.nix) | sed 's/\"//' | LC_ALL=C.UTF-8 sort -i >> $config_file
> +NIXPKGS_ALLOW_BROKEN= nix-instantiate --eval --strict --json maintainers/scripts/haskell/transitive-broken-packages.nix | jq -r . | LC_ALL=C.UTF-8 sort -i >> $config_file

There are other env vars as well, we unset them in `mark-broken.sh` which also calls this script.

Honestly, I think we should rather pass `--option restrict-eval true -I .` to all Nix invocations in the haskell scripts folder which would solve the problem once and for all…
