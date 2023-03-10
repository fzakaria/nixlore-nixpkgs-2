From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geekbench: 5.4.6 -> 6.0.1
Date: Fri, 10 Mar 2023 19:51:27 +0000
Message-ID: <220517.rc1132816253@nixpkgs.nixlore.dev>
In-Reply-To: <220517.patch.e873607c120d@nixpkgs.nixlore.dev>
References: <220517@nixpkgs.nixlore.dev> <220517.patch.e873607c120d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220517#discussion_r1132816253
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/geekbench/6.nix b/pkgs/tools/misc/geekbench/6.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +  dontConfigure = true;
> +  dontBuild = true;
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  buildInputs = [
> +    linuxPackages.nvidia_x11

For support for CUDA, I think it is better to use `addOpenGLRunpath` (it is a misnomer, it also works for non OpenGL drivers). This way, this package doesn't depend directly in a specific `NVIDIA` driver (that may or may not work since this driver is compiled to a specific version of kernel).
