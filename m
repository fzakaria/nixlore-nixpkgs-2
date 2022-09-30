From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimp: fix build on aarch64-darwin
Date: Fri, 30 Sep 2022 17:07:32 +0000
Message-ID: <193680.rc984792812@nixpkgs.nixlore.dev>
In-Reply-To: <193680.rc984720143@nixpkgs.nixlore.dev>
References: <193680@nixpkgs.nixlore.dev> <193680.rc984720143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193680#discussion_r984792812
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/resholve.nix b/pkgs/development/misc/resholve/resholve.nix
> @@ -19,15 +19,6 @@ python27Packages.buildPythonApplication {
> [...]
> -    Disable configargparse's tests on aarch64-darwin.
> -    Several of py27 scandir's tests fail on aarch64-darwin. Chain:
> -    configargparse -> pytest-check-hook -> pytest -> pathlib2 -> scandir
> -    TODO: drop if https://github.com/NixOS/nixpkgs/issues/156807 resolves?
> -    */
> -    (python27Packages.configargparse.overridePythonAttrs (old: {
> -      doCheck = stdenv.hostPlatform.system != "aarch64-darwin";
> -    }))

Done.
