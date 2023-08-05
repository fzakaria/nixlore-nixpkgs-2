From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages.autoAddOpenGLRunpathHook: fix to skip unsupported
Date: Sat, 05 Aug 2023 11:41:29 +0000
Message-ID: <245789.rc1285029521@nixpkgs.nixlore.dev>
In-Reply-To: <245789.patch.8b4275f955c7@nixpkgs.nixlore.dev>
References: <245789@nixpkgs.nixlore.dev> <245789.patch.8b4275f955c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245789#discussion_r1285029521
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/dcgm/default.nix b/pkgs/os-specific/linux/dcgm/default.nix
> @@ -104,36 +104,30 @@ in gcc11Stdenv.mkDerivation rec {
> [...]
> +  strictDeps = true;
> +
>    nativeBuildInputs = [
> -    addOpenGLRunpath
> +    # autoAddOpenGLRunpathHook does not actually depend on or incur any dependency
> +    # of cudaPackages. It merely adds an impure, non-Nix PATH to the RPATHs of
> +    # executables that need to use cuda at runtime.
> +    cudaPackages_12.autoAddOpenGLRunpathHook

Why hardcode the vetsion?
