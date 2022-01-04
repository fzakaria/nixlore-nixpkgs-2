From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Networkd containers
Date: Tue, 04 Jan 2022 20:11:11 +0000
Message-ID: <140669.rc778358524@nixpkgs.nixlore.dev>
In-Reply-To: <140669.patch.1fd3769c6cb2@nixpkgs.nixlore.dev>
References: <140669@nixpkgs.nixlore.dev> <140669.patch.1fd3769c6cb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140669#discussion_r778358524
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sudo/nspawn.nix b/pkgs/tools/security/sudo/nspawn.nix
> @@ -0,0 +1,18 @@
> [...]
> +  nativeBuildInputs = nativeBuildInputs ++ [ autoreconfHook ];
> +  configureFlags = configureFlags ++ [
> +    "--enable-static-sudoers"
> +  ];
> +  meta = meta // {
> +    maintainers = meta.maintainers ++ [ lib.maintainers.ma27 ];
> +    description = "`sudo(8)`, but with `--enable-static-sudoers`";
> +  };

The original sudo package already has two options https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/sudo/default.nix#L11-L12 . Maybe we can add a third one like ``withStaticSudoers`` to make sure this is well supported on updates?
