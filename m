From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.openssh: fix build
Date: Wed, 19 Jan 2022 14:14:25 +0000
Message-ID: <155399.rc787785629@nixpkgs.nixlore.dev>
In-Reply-To: <155399.rc787163187@nixpkgs.nixlore.dev>
References: <155399@nixpkgs.nixlore.dev> <155399.rc787163187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155399#discussion_r787785629
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -98,6 +82,8 @@ stdenv.mkDerivation rec {
>      ++ optional (!linkOpenssl) "--without-openssl"
>      ++ extraConfigureFlags;
>  
> +  ${if stdenv.hostPlatform.isStatic then "NIX_LDFLAGS" else null}="-lkeyutils -laudit";
> +

> And I thought NIX_LDFLAGS is generally frown upon.

That is correct. For some reason, the `LDFLAGS` is not respected here, so I don't see another way.
