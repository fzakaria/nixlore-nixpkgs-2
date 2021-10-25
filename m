From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: Fix wrong shell for cross compiled package
Date: Mon, 25 Oct 2021 06:07:09 +0000
Message-ID: <141959.rc735280414@nixpkgs.nixlore.dev>
In-Reply-To: <141959.rc735167406@nixpkgs.nixlore.dev>
References: <141959@nixpkgs.nixlore.dev> <141959.rc735167406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141959#discussion_r735280414
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -97,8 +97,10 @@ stdenv.mkDerivation {
>  
>    makeFlags = [
>      "prefix=\${out}"
> -    "SHELL_PATH=${stdenv.shell}"
>    ]
> +  # Git do not allow to set a shell for building and run-time, therefor
> +  # /bin/sh is a better default for a cross-compiled Git.

The path /bin/sh is embedded in binaries and I did not find an easy way to replace the path without breaking the executable.
