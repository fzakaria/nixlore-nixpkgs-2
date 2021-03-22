From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lm-sensors: Read system configuration files from /etc directory
Date: Mon, 22 Mar 2021 13:33:50 +0000
Message-ID: <117168.rc598718059@nixpkgs.nixlore.dev>
In-Reply-To: <117168.patch.99c7befb5c6e@nixpkgs.nixlore.dev>
References: <117168@nixpkgs.nixlore.dev> <117168.patch.99c7befb5c6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117168#discussion_r598718059
X-GitHub-Login: jtojnar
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

`DESTDIR` is problematic https://github.com/NixOS/nixpkgs/issues/65718. Try overriding `ETCDIR` in `installFlags`.
