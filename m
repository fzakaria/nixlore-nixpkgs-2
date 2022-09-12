From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_rpcsvc-proto:_pull_patch_to_follow_RPCGEN=5FCPP?= =?utf-8?q?_env_var_and_replace_fal=E2=80=A6?=
Date: Mon, 12 Sep 2022 23:29:04 +0000
Message-ID: <190949.rc969012827@nixpkgs.nixlore.dev>
In-Reply-To: <190949.patch.9fa0e55f243d@nixpkgs.nixlore.dev>
References: <190949@nixpkgs.nixlore.dev> <190949.patch.9fa0e55f243d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190949#discussion_r969012827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rpcsvc-proto/default.nix b/pkgs/tools/misc/rpcsvc-proto/default.nix
> @@ -11,12 +11,27 @@ stdenv.mkDerivation rec {
> [...]
> +  RPCGEN_CPP = "${stdenv.cc.targetPrefix}cpp";
> +
> +  postPatch = ''
> +    # replace fallback cpp with the target prefixed cpp
> +    substituteInPlace rpcgen/rpc_main.c \
> +      --replace 'CPP = "cpp"' \
> +                'CPP = "${targetPackages.stdenv.cc.targetPrefix}cpp"'
> +  '' + lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''

How about we do this always? I hope this would prevent cross regressions when updating.
