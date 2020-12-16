From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomad: add optional nvml support
Date: Wed, 16 Dec 2020 15:57:35 +0000
Message-ID: <107030.rc544415547@nixpkgs.nixlore.dev>
In-Reply-To: <107030.patch.1f91cada6174@nixpkgs.nixlore.dev>
References: <107030@nixpkgs.nixlore.dev> <107030.patch.1f91cada6174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107030#discussion_r544415547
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

I'm not sure if we want to co-opt `config.cudaSupport` here, since this has nothing to do with cuda. I used it because that seems to be the convention for enabling NVidia GPU-related features.

Happy to do something else here though.
