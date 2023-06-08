From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Thu, 08 Jun 2023 14:44:48 +0000
Message-ID: <235024.rc1223149074@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1222633983@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1222633983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1223149074
X-GitHub-Login: de11n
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

For so files yes, but for bins the RPATH is reliable unless `LD_*` things are in the mix... but in that scenario it's the caller's fault. ;)
