From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocsolver: init at (WIP)
Date: Mon, 28 Nov 2022 04:45:23 +0000
Message-ID: <202705.rc1033123321@nixpkgs.nixlore.dev>
In-Reply-To: <202705.rc1033005722@nixpkgs.nixlore.dev>
References: <202705@nixpkgs.nixlore.dev> <202705.rc1033005722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202705#discussion_r1033123321
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocsolver/default.nix b/pkgs/development/libraries/rocsolver/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  ] ++ lib.optionals buildBenchmarks [
> +    "benchmark"
> +  ];
> +
> +  src = fetchFromGitHub {
> +    owner = "ROCmSoftwarePlatform";
> +    repo = "rocSOLVER";
> +    rev = "rocm-${finalAttrs.rocmVersion}";

Oh, you commented on something else, my bad.
The rocm (repo) releases seem to differ from the actual tags.
From what I understand, the repo (generally) has it's own version, and is updated to each rocm version.
The repo version seems to be repo-specific changes.
