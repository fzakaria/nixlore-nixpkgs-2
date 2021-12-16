From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 17.40 -> 21.30
Date: Thu, 16 Dec 2021 21:47:30 +0000
Message-ID: <151019.rc770942662@nixpkgs.nixlore.dev>
In-Reply-To: <151019.patch.9e47e6097156@nixpkgs.nixlore.dev>
References: <151019@nixpkgs.nixlore.dev> <151019.patch.9e47e6097156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151019#discussion_r770942662
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/amdgpu-pro/default.nix b/pkgs/os-specific/linux/amdgpu-pro/default.nix
> @@ -22,149 +22,123 @@ let
> [...]
> -  version = "17.40";
> +  version = "21.30";
>    pname = "amdgpu-pro";
> -  build = "${version}-492261";
> +  build = "${version}-1290604";
>  
> -  libCompatDir = "/run/lib/${libArch}";
> +  outputs = [ "out" ] ++ optionals (!libsOnly) [ "fw" "kmod" ];

I'm not so sure this is the best way, but using $out for these seemed to pollute the system.
