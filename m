From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Fri, 13 May 2022 01:37:58 +0000
Message-ID: <172660.rc871932622@nixpkgs.nixlore.dev>
In-Reply-To: <172660.patch.94f5bd2051f5@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev> <172660.patch.94f5bd2051f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#discussion_r871932622
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/open.nix b/pkgs/os-specific/linux/nvidia-x11/open.nix
> @@ -0,0 +1,37 @@
> [...]
> +  pname = "nvidia-open";
> +  version = "${kernel.version}-${nvidia_x11.version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "NVIDIA";
> +    repo = "open-gpu-kernel-modules";
> +    rev = nvidia_x11.version;
> +    inherit sha256;

nit: we're currently trying to move everything towards SRI hashes and off of the sha256 attribute
