From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audit: pull upstream fix for linux-headers-5.15
Date: Mon, 22 Nov 2021 15:41:54 +0000
Message-ID: <144077.rc754399775@nixpkgs.nixlore.dev>
In-Reply-To: <144077.patch.19659a70b49b@nixpkgs.nixlore.dev>
References: <144077@nixpkgs.nixlore.dev> <144077.patch.19659a70b49b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144077#discussion_r754399775
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/audit/default.nix b/pkgs/os-specific/linux/audit/default.nix
> @@ -19,8 +20,7 @@ stdenv.mkDerivation rec {
>    outputs = [ "bin" "dev" "out" "man" ];
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
> -  nativeBuildInputs = lib.optionals stdenv.hostPlatform.isMusl
> -    [ autoconf automake libtool ];
> +  nativeBuildInputs = [ autoconf automake libtool autoreconfHook ];

```suggestion
  nativeBuildInputs = [ autoreconfHook ];
```
included in the hook
