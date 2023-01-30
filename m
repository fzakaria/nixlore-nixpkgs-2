From: "fedeinthemix" <fedeinthemix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Mon, 30 Jan 2023 09:42:59 +0000
Message-ID: <210685.rc1090382801@nixpkgs.nixlore.dev>
In-Reply-To: <210685.rc1089816132@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.rc1089816132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1090382801
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/julia.section.md b/doc/languages-frameworks/julia.section.md
> @@ -0,0 +1,23 @@
> [...]
> +
> +The list of Julia packages in Nixpkgs is accessible through the
> +compiler passthru attribute set `juliaPackages`, for example
> +`julia-bin.juliaPackages`.
> +
> +Note that, if you try to add a nixpkgs provided package to a Julia
> +environment when a newer version is available upstream, the Julia
> +package manager `Pkg` will prefer the latter. To prevent this you can

No. When you add a package through `withPackages` you can just `import` it in Julia and you'll get the nixpkgs version. However, if you need a package not in nixpkgs then you typically create a Julia environment.
 Julia environments are similar to Phython virtual environments and you create them with the help of the Julia package manager `Pkg`. By default when you add a package it looks for the newest version even if there is a version available on your system. That's a Julia developers decision, not a nixpkgs one. If you don't want that you can do as I explained. A user can simply set an environment variable to always work offline if he so wants.
After the environment is created all package versions are fixed.
