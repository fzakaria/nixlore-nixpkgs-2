From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages.{triton,manta}: repackage using buildNpmPackage
Date: Sat, 06 May 2023 12:27:33 +0000
Message-ID: <230158.rc1186690198@nixpkgs.nixlore.dev>
In-Reply-To: <230158.rc1186388408@nixpkgs.nixlore.dev>
References: <230158@nixpkgs.nixlore.dev> <230158.rc1186388408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230158#discussion_r1186690198
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/manta/default.nix b/pkgs/tools/admin/manta/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +  src = fetchurl {
> +    url = "https://registry.npmjs.org/${pname}/-/${source.filename}";
> +    hash = source.integrity;
> +  };
> +
> +  npmDepsHash = source.deps;
> +
> +  dontNpmBuild = true;

Fixed, thanks.
