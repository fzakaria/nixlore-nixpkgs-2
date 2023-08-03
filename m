From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nvidia: clean up and add dynamic boost
Date: Thu, 03 Aug 2023 13:23:52 +0000
Message-ID: <244060.rc1283200243@nixpkgs.nixlore.dev>
In-Reply-To: <244060.rc1283152934@nixpkgs.nixlore.dev>
References: <244060@nixpkgs.nixlore.dev> <244060.rc1283152934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244060#discussion_r1283200243
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix
> @@ -238,6 +244,11 @@ in {
>            assertion = cfg.open -> (cfg.package ? open && cfg.package ? firmware);
>            message = "This version of NVIDIA driver does not provide a corresponding opensource kernel driver";
>          }
> +
> +        {

From `NVIDIA_Changelog`:

     2022-01-11 version 510.39.01

    * Added a new daemon, nvidia-powerd, to provide support for
      the Dynamic Boost feature on supported systems. Dynamic Boost
      balances power between the CPU and the GPU for improved performance.
      For more details, see the "Dynamic Boost on Linux" chapter in the README.

Looks like they added the files, but didn't actually include the documentation for that release. I guess its fine to leave on the original version then.
