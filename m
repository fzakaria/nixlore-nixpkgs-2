From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] faiss: use the redistributable cuda
Date: Tue, 12 Apr 2022 22:25:09 +0000
Message-ID: <168380.rc848919129@nixpkgs.nixlore.dev>
In-Reply-To: <168380.rc848596356@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev> <168380.rc848596356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380#discussion_r848919129
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nvidia-thrust/default.nix b/pkgs/development/libraries/nvidia-thrust/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, enableOpenmp ? true
> +, enableTbb ? false
> +, tbb
> +, hostSystem ? "CPP"
> +, deviceSystem ? let
> +    devices = lib.optional cudaSupport "CUDA"
> +      ++ lib.optional enableTbb "TBB"
> +      ++ lib.optional enableOpenmp "OMP"

Also -- more importantly -- I find this logic to be incredibly confusing. IIUC there are 4 possible values for `deviceSystem` (CPP, OMP, TBB, CUDA) and 3 possible values for `hostSystem` (CPP, OMP, TBB). What about just letting the user specify deviceSystem instead of using flags like `cudaSupport`, `enableTbb`, `enableOpenmp`?

Optionally adding a bunch of things to a list and then taking the its `head` is just kinda confusing IMHO. Having multiple, mutually-exclusive boolean flags violates the whole "make illegal states unrepresentable" principle.
