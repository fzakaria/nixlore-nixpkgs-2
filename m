From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xplorer: init at unstable-2022-08-11
Date: Fri, 02 Sep 2022 10:25:04 +0000
Message-ID: <187547.rc961531947@nixpkgs.nixlore.dev>
In-Reply-To: <187547.patch.58754daf4078@nixpkgs.nixlore.dev>
References: <187547@nixpkgs.nixlore.dev> <187547.patch.58754daf4078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187547#discussion_r961531947
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/file-managers/xplorer/default.nix b/pkgs/applications/file-managers/xplorer/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  cargoSha256 = "sha256-U97V3b/luAsGxSFszwSNu0fvd6PpieDgF1BVECH2pMQ=";
> +
> +  # Copy the frontend static resources to final build directory
> +  # Also modify tauri.conf.json so that it expects the resources at the new location
> +  preBuild = ''
> +    mkdir -p frontend-build
> +    cp -R ${frontend-build}/src frontend-build

Would symlinking work here?
