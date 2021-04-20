From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Generalize builder to any-bsd setup hook
Date: Tue, 20 Apr 2021 14:52:48 +0000
Message-ID: <119916.rc616761739@nixpkgs.nixlore.dev>
In-Reply-To: <119916.rc616548950@nixpkgs.nixlore.dev>
References: <119916@nixpkgs.nixlore.dev> <119916.rc616548950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119916#discussion_r616761739
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
> @@ -414,7 +453,16 @@ let
> [...]
>      sha256 = "128m77k16i7frvk8kifhmxzk7a37m7z1s0bbmja3ywga6sx6v6sq";
> -    nativeBuildInputs = [ makeMinimal install mandoc groff nbperf rpcgen ];
> +    nativeBuildInputs = [
> +      bsdSetupHook netbsdSetupHook
> +      makeMinimal
> +      install mandoc groff nbperf rpcgen
> +    ];
> +    # Hack around coreutils from wrapper clobbering some things

Ah oops I can get rid of that. I needed it before because I had `depsBuildBuild = [ buildPackages.stdenv.cc ]`, which unfortunately changes the PATH in its setup hook. But I just rid of that, because I need `RPCGEN_CPP` anyways to fix that rpcgen issue.
