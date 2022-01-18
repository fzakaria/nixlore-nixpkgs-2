From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.openssh: fix build
Date: Tue, 18 Jan 2022 21:28:27 +0000
Message-ID: <155399.rc787163187@nixpkgs.nixlore.dev>
In-Reply-To: <155399.patch.b7480c8674b4@nixpkgs.nixlore.dev>
References: <155399@nixpkgs.nixlore.dev> <155399.patch.b7480c8674b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155399#discussion_r787163187
X-GitHub-Login: KAction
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

Nice. Didn't knew about this "null =" trick
