From: "pmeiyu" <pmeiyu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm-sensors: Read system configuration files from /etc directory
Date: Tue, 23 Mar 2021 04:48:43 +0000
Message-ID: <117168.rc599267848@nixpkgs.nixlore.dev>
In-Reply-To: <117168.rc598718059@nixpkgs.nixlore.dev>
References: <117168@nixpkgs.nixlore.dev> <117168.rc598718059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117168#discussion_r599267848
X-GitHub-Login: pmeiyu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/lm-sensors/default.nix b/pkgs/os-specific/linux/lm-sensors/default.nix
> @@ -19,8 +19,8 @@ stdenv.mkDerivation rec {
>     ++ lib.optional sensord rrdtool;
>  
>    makeFlags = [
> -    "PREFIX=${placeholder "out"}"
> -    "ETCDIR=${placeholder "out"}/etc"
> +    "DESTDIR=${placeholder "out"}"

@jtojnar Thank you for your suggestion. I have removed `DESTDIR` from `makeFlags` and moved ETCDIR into `installFlags`.
