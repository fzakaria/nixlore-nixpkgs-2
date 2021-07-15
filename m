From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libconfig: fix static build
Date: Thu, 15 Jul 2021 14:09:18 +0000
Message-ID: <130267.rc670498801@nixpkgs.nixlore.dev>
In-Reply-To: <130267@nixpkgs.nixlore.dev>
References: <130267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130267#discussion_r670498801
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -117,6 +117,11 @@ in {
>      gssSupport = false;
>    };
>  
> +  libconfig = super.libconfig.overrideAttrs (old: {
> +    # building the examples fails because they are linked dynamically
> +    configureFlags = (old.configureFlags or [ ]) ++ [ "--disable-examples" ];

Could you move this to the package itself using by checking the `stdenv.hostPlatform.isStatic` flag?
