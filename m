From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] obs-studio-plugins.obs-backgroundremoval: 0.5.16 -> 1.1.13
Date: Sun, 28 Apr 2024 22:26:12 +0000
Message-ID: <230775.rc1582422889@nixpkgs.nixlore.dev>
In-Reply-To: <230775.rc1542158235@nixpkgs.nixlore.dev>
References: <230775@nixpkgs.nixlore.dev> <230775.rc1542158235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230775#discussion_r1582422889
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix b/pkgs/applications/video/obs-studio/plugins/obs-backgroundremoval/default.nix
> @@ -2,44 +2,52 @@
> [...]
> +  buildPhase = ''
> +     cd ..
> +     cmake --build build_x86_64 --parallel
> +  '';
> +
> +  installPhase = ''
> +    cmake --install build_x86_64 --prefix "$out"
>    '';

I think the project is using pretty new cmake stuff we don't have explicit support for.

---


> cmakeFlags will apply to the normal buildPhase, right?

It applies to the configure phase https://github.com/NixOS/nixpkgs/blob/c5b25a6eb94539cdeac8971e05f71e12e9e7e8a3/pkgs/by-name/cm/cmake/setup-hook.sh#L141-L144

> How to specify flags for installPhase?

Apparently there is no hook for that.

>  Where is the documentation about this?

https://github.com/NixOS/nixpkgs/blob/master/doc/hooks/cmake.section.md
