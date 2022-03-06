From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mips64el support
Date: Sun, 06 Mar 2022 20:53:07 +0000
Message-ID: <161158.rc820285613@nixpkgs.nixlore.dev>
In-Reply-To: <161158@nixpkgs.nixlore.dev>
References: <161158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161158#discussion_r820285613
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/common.nix b/pkgs/development/libraries/glibc/common.nix
> @@ -182,6 +182,14 @@ stdenv.mkDerivation ({
> [...]
> +  # Glibc's configuration machinery cannot parse *-muslabi64, and
> +  # fails with a very cryptic error message.  This goes in
> +  # extraConfigureFlags so it comes after the --host= added by stdenv,
> +  # thereby overriding it.
> +  extraConfigureFlags = lib.optionals (stdenv.hostPlatform.isMusl && stdenv.hostPlatform.isMips64n64 && stdenv.hostPlatform.isLittleEndian) [
> +      "--host=mips64el-linux-musl"
> +  ];
> +

Skip this for now please. Then this is 0 rebuilds and we can go straight to master.

(Also, a better approach is to rely on our gnu-config updating I think? We can worry about that in a subsequent PR.)
