From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Thu, 26 Jan 2023 15:32:03 +0000
Message-ID: <158486.rc1088003803@nixpkgs.nixlore.dev>
In-Reply-To: <158486.patch.d35f5c2695ee@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev> <158486.patch.d35f5c2695ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#discussion_r1088003803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29649,6 +29649,30 @@ with pkgs;
> [...]
> +    programs.singularity = {
> +      enable = true;
> +      package = singularity;
> +    };
> +  }).config.programs.singularity.packageOverriden
> +  .overrideAttrs (oldAttrs: {
> +    meta.description = "";
> +  });

Please move this into the file we already inherit from. Also Can we give this a nice name even if it is internal?
