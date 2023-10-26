From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] azure-functions-core-tools: build from source + update to 4.0.5413
Date: Thu, 26 Oct 2023 08:27:32 +0000
Message-ID: <258202.rc1372783962@nixpkgs.nixlore.dev>
In-Reply-To: <258202.patch.6fedcb4fe157@nixpkgs.nixlore.dev>
References: <258202@nixpkgs.nixlore.dev> <258202.patch.6fedcb4fe157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258202#discussion_r1372783962
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azure-functions-core-tools/default.nix b/pkgs/development/tools/azure-functions-core-tools/default.nix
> @@ -1,94 +1,45 @@
> [...]
> +    owner = "Azure";
> +    repo = "azure-functions-core-tools";
> +    rev = "${version}";
> +    sha256 = "sha256-/lkEjHcbJC5J2yeoOnTKV4PCU6YcKe7xL6jpHm0f7H8=";
>    };
> -
> -  platformInfo = builtins.getAttr stdenv.targetPlatform.system platforms;
> +  gozip = callPackage ./gozip.nix { inherit src version; };

This is so short, we can also inline it
