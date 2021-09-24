From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix libnvidia-container when running x-server on intel
Date: Fri, 24 Sep 2021 11:16:39 +0000
Message-ID: <132655.rc715527079@nixpkgs.nixlore.dev>
In-Reply-To: <132655.rc715422350@nixpkgs.nixlore.dev>
References: <132655@nixpkgs.nixlore.dev> <132655.rc715422350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132655#discussion_r715527079
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/libnvidia-container/default.nix b/pkgs/applications/virtualization/libnvidia-container/default.nix
> @@ -7,6 +7,7 @@
>  , libseccomp
>  , rpcsvc-proto
>  , libtirpc
> +, nvidia_x11

Hm. That's somewhat confusing. This option should generate these directories.
https://github.com/NixOS/nixpkgs/blob/ed4771d6e23001d55bf6b422699ad798dcd61d77/nixos/modules/hardware/video/nvidia.nix#L336
Maybe you have conflicting definitions in your configuration.nix?
Could you maybe share a minimal example to reproduce the issue?
As far as I understand this should already work and makes this workaround less attractive.
