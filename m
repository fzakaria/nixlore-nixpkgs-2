From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Introduce `dockerTools.buildNixShellImage`
Date: Thu, 12 May 2022 19:58:34 +0000
Message-ID: <172736.rc871761473@nixpkgs.nixlore.dev>
In-Reply-To: <172736.patch.8ec0837a72b5@nixpkgs.nixlore.dev>
References: <172736@nixpkgs.nixlore.dev> <172736.patch.8ec0837a72b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172736#discussion_r871761473
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
> @@ -312,3 +312,108 @@ buildImage {
>  ```
>  
>  Creating base files like `/etc/passwd` or `/etc/login.defs` is necessary for shadow-utils to manipulate users and groups.
> +
> +## buildDerivationImage {#ssec-pkgs-dockerTools-buildDerivationImage}
> +
> +Create a Docker image that sets up the shell/build environment of a derivation. With Docker, this environment is similarly sandboxed as if the derivation were built with `nix-build`. But it also behaves like an interactive `nix-shell`. If the derivation is fully buildable (i.e. `nix-build` can be used on it), running `buildDerivation` inside such a Docker container will build the derivation, with all its outputs being available in the correct `/nix/store` paths, pointed to by the respective environment variables like `$out`, etc.

IIUC, you still have network access which would be a important difference with a sandboxed build. If i'm right, could you mention this difference?
