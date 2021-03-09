From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Tue, 09 Mar 2021 14:11:56 +0000
Message-ID: <112477.rc590402407@nixpkgs.nixlore.dev>
In-Reply-To: <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev> <112477.patch.481832b32db4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#discussion_r590402407
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
> @@ -1,100 +1,90 @@
> [...]
> +}@attrs:
>  let
> +  overridable = builtins.removeAttrs attrs [ "compileFlags" ];
>  
> -  debugInfoFlag = lib.optionalString (enableDebugInfo || elixir.debugInfo) "--debug-info";
> +in
> +stdenv.mkDerivation (overridable // {
> +  name = "${name}-${version}";

I missed this earlier, but I think this means the `name` function argument should probably be renamed to `pname`.
