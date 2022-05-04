From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teleport: 8.1.3 -> 9.1.2, add rdpclient
Date: Wed, 04 May 2022 07:52:45 +0000
Message-ID: <171165.rc864544367@nixpkgs.nixlore.dev>
In-Reply-To: <171165.rc862763655@nixpkgs.nixlore.dev>
References: <171165@nixpkgs.nixlore.dev> <171165.rc862763655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171165#discussion_r864544367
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

I was thinking about something like [this](https://gist.github.com/ymatsiuk/3bcb234b3cb7f2f89d46f090aaed30e7#file-disable-failing-tests-patch) 😉 which means we would have to maintain this patch further on 🤔
