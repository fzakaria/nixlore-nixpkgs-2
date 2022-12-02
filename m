From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Mesa 22.3.1
Date: Fri, 02 Dec 2022 15:25:16 +0000
Message-ID: <204125.rc1038254420@nixpkgs.nixlore.dev>
In-Reply-To: <204125.patch.cd53c071f2ce@nixpkgs.nixlore.dev>
References: <204125@nixpkgs.nixlore.dev> <204125.patch.cd53c071f2ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204125#discussion_r1038254420
X-GitHub-Login: hmenke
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

Maybe consider adding a `sysconfdir_install` option like pulseaudio and fwupd?
https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/firmware/fwupd/add-option-for-installation-sysconfdir.patch
https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/pulseaudio/add-option-for-installation-sysconfdir.patch
