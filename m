From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rocm: 4.0.1 -> 4.1.0
Date: Thu, 25 Mar 2021 10:27:27 +0000
Message-ID: <117450.rc601323780@nixpkgs.nixlore.dev>
In-Reply-To: <117450.rc600737918@nixpkgs.nixlore.dev>
References: <117450@nixpkgs.nixlore.dev> <117450.rc600737918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117450#discussion_r601323780
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/rocm-smi/default.nix b/pkgs/tools/system/rocm-smi/default.nix
> @@ -1,30 +1,52 @@
> [...]
> -  dontConfigure = true;
> -  dontBuild = true;
> +  postPatch = ''
> +    # Upstream ROCm is installed in an /opt directory. For this reason,
> +    # it does not completely follow FHS layout, creating top-level
> +    # rocm_smi, oam, and bindings top-level directories. Since rocm-smi
> +    # is a package that is typically installed, we change the paths to
> +    # follow FHS more closely.

If they are written in the phase the are treated as part of the command and updating them causes a rebuild because they are included in the drv. This also grows the size of the drv file which should be avoided especially for bigger comments. If they comments are just a line or two this is not a big problem but for bigger ones this can be avoided.
