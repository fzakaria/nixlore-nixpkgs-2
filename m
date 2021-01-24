From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] node-packages: updates, including node2nix 1.9.0
Date: Sun, 24 Jan 2021 09:35:44 +0000
Message-ID: <110394.rc563264652@nixpkgs.nixlore.dev>
In-Reply-To: <110394.rc562273196@nixpkgs.nixlore.dev>
References: <110394@nixpkgs.nixlore.dev> <110394.rc562273196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110394#discussion_r563264652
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

Perhaps the local variable could be renamed from `utillinux` to `util-linux` in node2nix.

I guess this problem will go away in the version of node2nix where support for nixos-20.09 is dropped.
