From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: Fix wrong shell for cross compiled package
Date: Sun, 24 Oct 2021 20:38:50 +0000
Message-ID: <141959.rc735167406@nixpkgs.nixlore.dev>
In-Reply-To: <141959.patch.7bfd3a845483@nixpkgs.nixlore.dev>
References: <141959@nixpkgs.nixlore.dev> <141959.patch.7bfd3a845483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141959#discussion_r735167406
X-GitHub-Login: r-burns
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

This is already an improvement, but I'd still like the cross-compiled git to refer exactly to its buildInputs in the store when possible. Can we add a postInstall `patchShebangs --host`  step when cross-compiling?
