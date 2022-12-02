From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 22.3.1
Date: Fri, 02 Dec 2022 15:28:29 +0000
Message-ID: <204125.rc1038257911@nixpkgs.nixlore.dev>
In-Reply-To: <204125.rc1038254420@nixpkgs.nixlore.dev>
References: <204125@nixpkgs.nixlore.dev> <204125.rc1038254420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204125#discussion_r1038257911
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/opencl.patch b/pkgs/development/libraries/mesa/opencl.patch
> @@ -69,3 +82,16 @@ index 14df6b86f7f..adcd5110342 100644
> [...]
> +   input : 'rusticl.icd.in',
> +   output : 'rusticl.icd',
> +   install : true,
> +-  install_dir : join_paths(get_option('sysconfdir'), 'OpenCL', 'vendors'),
> ++  install_dir : join_paths(get_option('prefix'), 'etc', 'OpenCL', 'vendors'),
> + )
> + 
> + if meson.version().version_compare('>= 0.58')

We should actually probably just not install those files, as we end up deleting them in `postInstall` anyway.
