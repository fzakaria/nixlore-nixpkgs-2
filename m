From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc_cli: init at 1.46.6
Date: Fri, 03 Feb 2023 05:47:49 +0000
Message-ID: <212165.rc1095378046@nixpkgs.nixlore.dev>
In-Reply-To: <212165.patch.8d994b64902a@nixpkgs.nixlore.dev>
References: <212165@nixpkgs.nixlore.dev> <212165.patch.8d994b64902a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212165#discussion_r1095378046
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/grpc_cli/default.nix b/pkgs/tools/networking/grpc_cli/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "grpc";
> +    repo = "grpc";
> +    rev = "v${version}";
> +    hash = "sha256-m55FKwqlAQ2Ge7y4RMFO4W1onu0NYARWrOygChJMxng=";
> +    fetchSubmodules = true;
> +  };
> +  buildInputs = [ automake cmake autoconf curl numactl ];

Some of these are apparently nativeBuildInputs (which is for compilers/build-time tools), buildInputs is only for libraries (run-time).
