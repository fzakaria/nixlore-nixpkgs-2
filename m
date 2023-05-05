From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages.{triton,manta}: repackage using buildNpmPackage
Date: Fri, 05 May 2023 18:27:25 +0000
Message-ID: <230158.rc1186389001@nixpkgs.nixlore.dev>
In-Reply-To: <230158.patch.60737bc2d103@nixpkgs.nixlore.dev>
References: <230158@nixpkgs.nixlore.dev> <230158.patch.60737bc2d103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230158#discussion_r1186389001
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/manta/default.nix b/pkgs/tools/admin/manta/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    updateScript = ./update.sh;
> +  };
> +
> +  meta = with lib; {
> +    description = "Manta Client CLIs and Node.js SDK (https://www.tritondatacenter.com/triton/object-storage)";
> +    homepage = "https://github.com/TritonDataCenter/node-manta";
> +    license = licenses.mit;
> +    platforms = platforms.all;

`buildNpmPackage` sets this by default, you should only set it if you have a good reason to do so. (Plus, `all` wouldn't even be correct here, I don't think.)
