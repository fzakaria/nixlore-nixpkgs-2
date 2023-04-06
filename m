From: "ionutnechita" <ionutnechita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_sunlight: init at 6.1.21
Date: Thu, 06 Apr 2023 19:16:26 +0000
Message-ID: <221129.rc1160165554@nixpkgs.nixlore.dev>
In-Reply-To: <221129.rc1137395063@nixpkgs.nixlore.dev>
References: <221129@nixpkgs.nixlore.dev> <221129.rc1137395063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221129#discussion_r1160165554
X-GitHub-Login: ionutnechita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/sunlight-kernels.nix b/pkgs/os-specific/linux/kernel/sunlight-kernels.nix
> @@ -0,0 +1,69 @@
> [...]
> +      SCHEDSTATS = lib.mkOverride 60 yes;
> +    };
> +
> +    extraMeta = {
> +      branch = lib.versions.majorMinor version;
> +      maintainers = with lib.maintainers; [ fortuneteller2k lovesegfault atemu ];
> +      description = "Sunlight Kernel. Built with custom settings and new features built to provide a stable, responsive and smooth desktop experience";
> +      broken = stdenv.isAarch64;

For now it's just aarch64. But in the future I will no longer want to be limited to architecture.
