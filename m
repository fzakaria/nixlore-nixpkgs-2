From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 17.40 -> 21.30
Date: Fri, 24 Dec 2021 09:21:36 +0000
Message-ID: <151019.rc774945608@nixpkgs.nixlore.dev>
In-Reply-To: <151019.patch.9e47e6097156@nixpkgs.nixlore.dev>
References: <151019@nixpkgs.nixlore.dev> <151019.patch.9e47e6097156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151019#discussion_r774945608
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amdgpu-pro/default.nix b/pkgs/os-specific/linux/amdgpu-pro/default.nix
> @@ -1,167 +1,206 @@
> [...]
> +
> +    perl -pi -e "$expr2" \
> +      $out/opt/amdgpu-pro/lib/libEGL.so.1 \
> +      $out/opt/amdgpu-pro/lib/libGL.so.1.2 \
> +      $out/opt/amdgpu-pro/lib/libGLX_amd.so.0
> +
> +    find $out -type f -exec perl -pi -e 's:/opt/amdgpu-pro/:/run/amdgpu-pro/:g' {} \;
> +    find $out -type f -exec perl -pi -e 's:/opt/amdgpu/:/run/amdgpu/:g' {} \;

Is string substitution with perl really a good solution here?

It was like this before, so I wouldn't see it as blocking but surely there must be a better solution.
