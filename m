From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add NVIDIA DCGM and DCGM-exporter (prometheus)
Date: Thu, 08 Jun 2023 08:19:56 +0000
Message-ID: <235024.rc1222633983@nixpkgs.nixlore.dev>
In-Reply-To: <235024.patch.1cdc3752a5f0@nixpkgs.nixlore.dev>
References: <235024@nixpkgs.nixlore.dev> <235024.patch.1cdc3752a5f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235024#discussion_r1222633983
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

Do you have a practical example of this and why using `addOpenGLRunpath` directly wouldn't be enough?

Because afaik other distros rely on ldconfig and the FHS to locate libraries, not the library rpath.
