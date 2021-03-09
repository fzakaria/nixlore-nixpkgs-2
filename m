From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bgpalerter: init at 1.28.1
Date: Tue, 09 Mar 2021 08:06:33 +0000
Message-ID: <115474.rc590050056@nixpkgs.nixlore.dev>
In-Reply-To: <115474.patch.07ab899137f3@nixpkgs.nixlore.dev>
References: <115474@nixpkgs.nixlore.dev> <115474.patch.07ab899137f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115474#discussion_r590050056
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/bgpalerter/default.nix b/pkgs/servers/monitoring/bgpalerter/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  inherit src version;
> +
> +  nativeBuildInputs = [ makeWrapper nodejs ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    ln -s ${buildEnv}/lib/node_modules node_modules

6000 lines is a too much code for a single package. Can you look `pkgs/development/node-packages/node-packages.json` on how to create build dependencies that gets added shared node packages set.
