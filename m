From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renameutils: fix package on darwin
Date: Tue, 08 Nov 2022 11:04:36 +0000
Message-ID: <195807.rc1016472258@nixpkgs.nixlore.dev>
In-Reply-To: <195807.patch.e94459bd94ca@nixpkgs.nixlore.dev>
References: <195807@nixpkgs.nixlore.dev> <195807.patch.e94459bd94ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195807#discussion_r1016472258
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/renameutils/default.nix b/pkgs/tools/misc/renameutils/default.nix
> @@ -9,9 +9,25 @@ stdenv.mkDerivation rec {
>      sha256 = "18xlkr56jdyajjihcmfqlyyanzyiqqlzbhrm6695mkvw081g1lnb";
>    };
>  
> -  patches = [ ./install-exec.patch ];
> +  patches = [ ./install-exec.patch ] ++ lib.optionals stdenv.isDarwin [ ./darwin.patch ];

Optional patches are not great. Also we do not use the g prefix for coreutils normally. Please try to wrap instead. Also why do we need to patch this first an later replace?
