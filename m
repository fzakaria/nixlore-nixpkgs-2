From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Enable cross-compilation between both Darwin platforms
Date: Thu, 28 Sep 2023 20:50:42 +0000
Message-ID: <256590.rc1340654471@nixpkgs.nixlore.dev>
In-Reply-To: <256590.rc1340469060@nixpkgs.nixlore.dev>
References: <256590@nixpkgs.nixlore.dev> <256590.rc1340469060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256590#discussion_r1340654471
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix b/pkgs/os-specific/darwin/apple-source-releases/xnu/default.nix
> @@ -56,27 +80,40 @@ appleDerivation' (if headersOnly then stdenvNoCC else stdenv) (
> [...]
> -  HOST_GM4 = "m4";
> -  MIGCC = "cc";
> -  ARCHS = arch;
> -  ARCH_CONFIGS = arch;
> -
> -  env.NIX_CFLAGS_COMPILE = "-Wno-error";
> +  env = {
> +    inherit headersOnly;

That’s leftover from debugging the environment. I’ll remove it.
