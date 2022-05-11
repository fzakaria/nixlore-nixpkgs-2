From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Wed, 11 May 2022 11:57:39 +0000
Message-ID: <147486.rc870211783@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r870211783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -0,0 +1,225 @@
> [...]
> +
> +    configureFlags = [ "FFLAGS=-fallow-argument-mismatch" ];
> +
> +    # libccp4 tries to read syminfo.lib by looking at an environment variable, which hinders reproducibility.
> +    # We hard-code this by providing a little patch and then passing the absolute path to syminfo.lib as a
> +    # preprocessor flag.
> +    preBuild = ''
> +      makeFlagsArray+=(CFLAGS='-DNIX_PROVIDED_SYMOP_FILE=\"$out/share/syminfo.lib\"')

Please use makeFlags which requires replacing ``$out`` with ``${placeholder "out"}``
