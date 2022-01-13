From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgadmin4: init at 6.3
Date: Thu, 13 Jan 2022 12:54:58 +0000
Message-ID: <154764.rc783930953@nixpkgs.nixlore.dev>
In-Reply-To: <154764.patch.0dda2d3888eb@nixpkgs.nixlore.dev>
References: <154764@nixpkgs.nixlore.dev> <154764.patch.0dda2d3888eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154764#discussion_r783930953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
> @@ -0,0 +1,152 @@
> [...]
> +  CPPFLAGS = "-DPNG_ARM_NEON_OPT=0";
> +
> +  format = "other";
> +
> +  postPatch = ''
> +    # don't build sphinx documentation
> +    sed -r 's|LC_ALL=en_US.UTF-8.* Makefile.sphinx .*$|true|g' -i Makefile
> +    patchShebangs .

Please be more specific which files need patching.
