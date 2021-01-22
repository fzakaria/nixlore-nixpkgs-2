From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] node-packages: updates, including node2nix 1.9.0
Date: Fri, 22 Jan 2021 07:54:02 +0000
Message-ID: <110394.rc562446630@nixpkgs.nixlore.dev>
In-Reply-To: <110394.rc562273196@nixpkgs.nixlore.dev>
References: <110394@nixpkgs.nixlore.dev> <110394.rc562273196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110394#discussion_r562446630
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -500,23 +503,44 @@ let
> [...]
> +    let
> +      nodeDependencies = buildNodeDependencies args;
>      in
>      stdenv.mkDerivation {
>        name = "node-shell-${name}-${version}";
>  
> -      buildInputs = [ python nodejs ] ++ stdenv.lib.optional (stdenv.isLinux) util-linux ++ buildInputs;
> +      buildInputs = [ python nodejs ] ++ lib.optional (stdenv.isLinux) utillinux ++ buildInputs;

this file is provided by node2nix, I think it would be better not to manually modify it.

the `utillinux` that is referred to here is a local variable, https://github.com/NixOS/nixpkgs/pull/110394/files#diff-e8627bff876cca02274a5c844f509e0bd78a7abf99b2a6343f1ae38847cc3502R7 .
