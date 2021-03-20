From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] assh: set version
Date: Sat, 20 Mar 2021 23:48:13 +0000
Message-ID: <117067.rc598195286@nixpkgs.nixlore.dev>
In-Reply-To: <117067.rc598181508@nixpkgs.nixlore.dev>
References: <117067@nixpkgs.nixlore.dev> <117067.rc598181508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117067#discussion_r598195286
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/assh/default.nix b/pkgs/tools/networking/assh/default.nix
> @@ -15,6 +20,10 @@ buildGoModule rec {
>  
>    doCheck = false;
>  
> +  preBuild = ''
> +    buildFlagsArray+=("-ldflags" "-s -w -X moul.io/assh/v2/pkg/version.Version=${version}")
> +  '';

This is fine. See https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md for the reasoning behind this.
