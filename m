From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: Fix wrong shell for cross compiled package
Date: Thu, 21 Oct 2021 18:39:39 +0000
Message-ID: <141959.rc733952782@nixpkgs.nixlore.dev>
In-Reply-To: <141959.patch.7bfd3a845483@nixpkgs.nixlore.dev>
References: <141959@nixpkgs.nixlore.dev> <141959.patch.7bfd3a845483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141959#discussion_r733952782
X-GitHub-Login: SuperSandro2000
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
> +  ++ (lib.optional (stdenv.buildPlatform == stdenv.hostPlatform) "SHELL_PATH=${stdenv.shell}")

```suggestion
  ++ lib.optional (stdenv.buildPlatform == stdenv.hostPlatform) "SHELL_PATH=${stdenv.shell}"
```
