From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydantic: speed up build
Date: Fri, 22 Apr 2022 10:46:17 +0000
Message-ID: <169569.rc856088875@nixpkgs.nixlore.dev>
In-Reply-To: <169569.rc855275075@nixpkgs.nixlore.dev>
References: <169569@nixpkgs.nixlore.dev> <169569.rc855275075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169569#discussion_r856088875
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic/default.nix b/pkgs/development/python-modules/pydantic/default.nix
> @@ -43,6 +43,8 @@ buildPythonPackage rec {
>      export HOME=$(mktemp -d)
>    '';
>  
> +  setupPyBuildFlags = [ "--parallel" "$NIX_BUILD_CORES" ];

Roger, I'll put up a new PR with these changes against `staging`.
