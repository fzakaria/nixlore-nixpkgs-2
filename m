From: "rogarb" <rogarb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inotify-tools: add fanotify support and refactor package expression
Date: Tue, 06 Jun 2023 09:57:06 +0000
Message-ID: <233767.rc1219322823@nixpkgs.nixlore.dev>
In-Reply-To: <233767.rc1219234030@nixpkgs.nixlore.dev>
References: <233767@nixpkgs.nixlore.dev> <233767.rc1219234030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233767#discussion_r1219322823
X-GitHub-Login: rogarb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/inotify-tools/default.nix b/pkgs/development/tools/misc/inotify-tools/default.nix
> @@ -11,6 +11,10 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-EYWVSgwoMjAlc/V5kv+2jfxEqWVW/lEoIxVd+ctEMsk=";
>    };
>  
> +  configureFlags = [
> +    (lib.enableFeature fanotifySupport "fanotify")

I just checked and it is seems to be actually enabled in the default common kernel configuration: [https://github.com/NixOS/nixpkgs/blob/e6db435973160591fe7348876a5567c729495175/pkgs/os-specific/linux/kernel/common-config.nix#L319](https://github.com/NixOS/nixpkgs/blob/e6db435973160591fe7348876a5567c729495175/pkgs/os-specific/linux/kernel/common-config.nix#L319)
