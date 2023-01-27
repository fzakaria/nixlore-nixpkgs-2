From: "doriath" <doriath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc_cli: init at 1.46.6
Date: Fri, 27 Jan 2023 19:33:54 +0000
Message-ID: <212165.rc1089353531@nixpkgs.nixlore.dev>
In-Reply-To: <212165.rc1086450105@nixpkgs.nixlore.dev>
References: <212165@nixpkgs.nixlore.dev> <212165.rc1086450105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212165#discussion_r1089353531
X-GitHub-Login: doriath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/grpc_cli/default.nix b/pkgs/tools/networking/grpc_cli/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "grpc";
> +    repo = "grpc";
> +    rev = "18dda3c586b2607d8daead6b97922e59d867bb7d";
> +    sha256 = "sha256-m55FKwqlAQ2Ge7y4RMFO4W1onu0NYARWrOygChJMxng=";
> +    fetchSubmodules = true;
> +  };
> +  configurePhase = "true";

I believe by default it calls `./configure`, based on https://nixos.org/manual/nixpkgs/stable/#ssec-configure-phase. And I want this phase to be a no-op, so I just run `true`.
