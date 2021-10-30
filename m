From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitMinimal: Fix wrong shell for cross compiled package
Date: Sat, 30 Oct 2021 10:07:49 +0000
Message-ID: <141959.rc739634804@nixpkgs.nixlore.dev>
In-Reply-To: <141959.patch.7bfd3a845483@nixpkgs.nixlore.dev>
References: <141959@nixpkgs.nixlore.dev> <141959.patch.7bfd3a845483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141959#discussion_r739634804
X-GitHub-Login: Artturin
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

```suggestion
  # Git does not allow setting a shell separately for building and run-time.
  # Therefore lets leave it at the default /bin/sh when cross-compiling
```
