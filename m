From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: fix build on darwin
Date: Thu, 19 Aug 2021 04:28:48 +0000
Message-ID: <130639.rc691770336@nixpkgs.nixlore.dev>
In-Reply-To: <130639.rc672915086@nixpkgs.nixlore.dev>
References: <130639@nixpkgs.nixlore.dev> <130639.rc672915086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130639#discussion_r691770336
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4185,7 +4185,7 @@ in
>    };
>  
>    diffoscope = diffoscopeMinimal.override {
> -    enableBloat = true;
> +    enableBloat = !stdenv.isDarwin;

yes, I think that would preferable instead of keeping a broken package on darwin
