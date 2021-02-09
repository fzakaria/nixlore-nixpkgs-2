From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildRustPackage: factor out setting up .cargo/config to cargoSetupHook
Date: Tue, 09 Feb 2021 11:03:54 +0000
Message-ID: <112500.rc572792598@nixpkgs.nixlore.dev>
In-Reply-To: <112500.rc572785276@nixpkgs.nixlore.dev>
References: <112500@nixpkgs.nixlore.dev> <112500.rc572785276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112500#discussion_r572792598
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/hooks/cargo-setup-hook.sh b/pkgs/build-support/rust/hooks/cargo-setup-hook.sh
> @@ -0,0 +1,84 @@
> [...]
> +    fi
> +
> +    config="$(pwd)/$cargoDepsCopy/.cargo/config";
> +    if [[ ! -e $config ]]; then
> +      config=@defaultConfig@
> +    fi;
> +
> +    tmp_config=`mktemp`

Thanks, fixed!
