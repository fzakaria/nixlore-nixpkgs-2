From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Thu, 08 Jun 2023 13:55:32 +0000
Message-ID: <235024.rc1223079592@nixpkgs.nixlore.dev>
In-Reply-To: <235024.rc1222633983@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.rc1222633983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1223079592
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

I am deploying this package to both NixOS machines and RHEL machines with Nix installed. On the RHEL machines, it's important that I have control of the *order* in which libraries get loaded. I need libcuda to be loaded from `/lib[64]` but I don't want anything else loaded from there. So this option allows the Nix glibc etc. to take precedence over any FHS paths. I can easily override this option to make a build variant that works on RHEL.
