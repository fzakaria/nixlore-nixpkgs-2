From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qovery-cli: 0.61.0 -> 0.63.0
Date: Thu, 03 Aug 2023 06:10:34 +0000
Message-ID: <246398.rc1282689948@nixpkgs.nixlore.dev>
In-Reply-To: <246398.patch.bf67dadda4e8@nixpkgs.nixlore.dev>
References: <246398@nixpkgs.nixlore.dev> <246398.patch.bf67dadda4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246398#discussion_r1282689948
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/qovery-cli/default.nix b/pkgs/tools/admin/qovery-cli/default.nix
> @@ -8,16 +8,16 @@
> [...]
> +  version = "0.63.0";
>  
>    src = fetchFromGitHub {
>      owner = "Qovery";
>      repo = pname;
> -    rev = "v${version}";
> -    hash = "sha256-V3tKUIpSO1oGpkHjkFWAtBoe91va6q2HInZsHrjWhQ0=";
> +    rev = "refs/tagsv${version}";

missing slash, so that Hydra fails:
https://hydra.nixos.org/log/gscsd5c3277iv9cvz5mszw3np6qkmvds-source.drv
(you probably had it prefetched locally)
