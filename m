From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Thu, 08 Jun 2023 14:39:58 +0000
Message-ID: <235024.rc1223143009@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1222633983@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1222633983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1223143009
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +, jsoncpp
> +, libevent
> +, libyamlcpp
> +, plog
> +, python3
> +, tclap_1_4
> +
> +# Allow builds targeting non-NixOS distros to adjust where libcuda.so is found

I'm honestly not sure if you can use the RPATH to prevent that behavior since it only affects the load order for that specific dynamic library. Once you load something outside of the nix store it can load anything it wants. The only way to prevent this is to load the required libraries yourself before you load the external library.
