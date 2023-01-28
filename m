From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Julia packages with binary blobs failures and add `withPackages` attribute
Date: Sat, 28 Jan 2023 21:21:36 +0000
Message-ID: <210685.rc1089816132@nixpkgs.nixlore.dev>
In-Reply-To: <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
References: <210685@nixpkgs.nixlore.dev> <210685.patch.331a96c699c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210685#discussion_r1089816132
X-GitHub-Login: SuperSandro2000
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

So the environments are completely impure and you will always get the latest?
This would completely unacceptable for nixpkgs.
