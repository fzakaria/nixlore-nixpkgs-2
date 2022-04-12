From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] faiss: use the redistributable cuda
Date: Tue, 12 Apr 2022 23:42:38 +0000
Message-ID: <168380.rc848953271@nixpkgs.nixlore.dev>
In-Reply-To: <168380.rc848596356@nixpkgs.nixlore.dev>
References: <168380@nixpkgs.nixlore.dev> <168380.rc848596356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168380#discussion_r848953271
X-GitHub-Login: SomeoneSerge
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

> illegal states irrepresentable

Agreed, now looking back the whole bally thing was a bit of an overkill

> list, `head`

Similarly top `optLevel` in faiss, the goal was to choose the best available level of acceleration.
I've now removed this logic for `deviceSystem`, but at the cost of somewhat obscuring `nvidia-thrust-intel`
