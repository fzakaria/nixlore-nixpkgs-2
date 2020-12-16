From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: add optional nvml support
Date: Wed, 16 Dec 2020 18:02:46 +0000
Message-ID: <107030.rc544509864@nixpkgs.nixlore.dev>
In-Reply-To: <107030.rc544415547@nixpkgs.nixlore.dev>
References: <107030@nixpkgs.nixlore.dev> <107030.rc544415547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107030#discussion_r544509864
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6040,9 +6040,13 @@ in
>    # with different versions we pin Go for all versions.
>    nomad_0_11 = callPackage ../applications/networking/cluster/nomad/0.11.nix {
>      buildGoPackage = buildGo114Package;
> +    inherit (linuxPackages) nvidia_x11;
> +    nvidiaGpuSupport = config.cudaSupport or (!stdenv.isLinux);

Cool. Thinking about it some more, I think another argument in favor of using `cudaSupport` is that if someone sets that to true, but then cannot use nomad's GPU device plugin that'd be real surprising.
