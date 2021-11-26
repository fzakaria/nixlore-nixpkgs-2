From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libresolv: fix build on aarch64-darwin
Date: Fri, 26 Nov 2021 11:20:40 +0000
Message-ID: <147453.rc757423504@nixpkgs.nixlore.dev>
In-Reply-To: <147453.patch.379160392442@nixpkgs.nixlore.dev>
References: <147453@nixpkgs.nixlore.dev> <147453.patch.379160392442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147453#discussion_r757423504
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/configd/default.nix b/pkgs/os-specific/darwin/apple-source-releases/configd/default.nix
> @@ -63,6 +64,8 @@ appleDerivation' stdenv {
>      EOF
>    '';
>  
> +  ${if headersOnly then "dontBuild" else null} = headersOnly;

You are sure this evals when headersOnly is false?
