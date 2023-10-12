From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtickit: refactor derivation
Date: Thu, 12 Oct 2023 17:01:18 +0000
Message-ID: <259479.rc1357129363@nixpkgs.nixlore.dev>
In-Reply-To: <259479.rc1357040692@nixpkgs.nixlore.dev>
References: <259479@nixpkgs.nixlore.dev> <259479.rc1357040692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259479#discussion_r1357129363
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtickit/default.nix b/pkgs/development/libraries/libtickit/default.nix
> @@ -1,54 +1,67 @@
> [...]
>    pname = "libtickit";
>    version = "0.4.3";
>  
>    src = fetchFromGitHub {
>      owner = "leonerd";
>      repo = "libtickit";
> -    rev = "v${version}";
> +    rev = "v${finalAttrs.version}";

I went with `let in` statement for the `version` variable. However, could you elaborate on this point: How come it will not work because this is a fixed output derivation?
