From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbsd: Generalize builder to any-bsd setup hook
Date: Tue, 20 Apr 2021 10:18:14 +0000
Message-ID: <119916.rc616548950@nixpkgs.nixlore.dev>
In-Reply-To: <119916.patch.82c231d17e51@nixpkgs.nixlore.dev>
References: <119916@nixpkgs.nixlore.dev> <119916.patch.82c231d17e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119916#discussion_r616548950
X-GitHub-Login: alyssais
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

Does this mean from stdenv.cc?
