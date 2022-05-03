From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: 8.1.3 -> 9.1.2, add rdpclient
Date: Tue, 03 May 2022 09:21:29 +0000
Message-ID: <171165.rc863604335@nixpkgs.nixlore.dev>
In-Reply-To: <171165.rc862763655@nixpkgs.nixlore.dev>
References: <171165@nixpkgs.nixlore.dev> <171165.rc862763655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171165#discussion_r863604335
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/teleport/default.nix b/pkgs/servers/teleport/default.nix
> @@ -61,22 +86,29 @@ buildGoModule rec {
> [...]
> +      cp -r ${webassets}/* webassets/
> +      make lib/web/build/webassets
> +
> +      cp -r ${rustDeps}/. .
> +    '';
>  
> -  doCheck = !stdenv.isDarwin;
> +  doCheck = false;

I wonder if there are lots of tests relying on described features (user lookup and shell) or it might make sense to just disable those impacted tests instead of whole suit? 🤔
