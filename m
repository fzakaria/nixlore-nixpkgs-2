From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] node-packages: updates, including node2nix 1.9.0
Date: Sat, 23 Jan 2021 23:05:10 +0000
Message-ID: <110394.rc563210346@nixpkgs.nixlore.dev>
In-Reply-To: <110394.rc562273196@nixpkgs.nixlore.dev>
References: <110394@nixpkgs.nixlore.dev> <110394.rc562273196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110394#discussion_r563210346
X-GitHub-Login: SuperSandro2000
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

I really don't like that this is a local variable because it makes reviewing harder but ofborg should now catch all those cases so I need to learn to ignore it.
