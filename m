From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libtool: fix /usr/bin/file impurity
Date: Tue, 12 Apr 2022 11:52:34 +0000
Message-ID: <166879.rc848345841@nixpkgs.nixlore.dev>
In-Reply-To: <166879.rc847767910@nixpkgs.nixlore.dev>
References: <166879@nixpkgs.nixlore.dev> <166879.rc847767910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166879#discussion_r848345841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -180,6 +180,22 @@ with pkgs;
>        }
>      '');
>  
> +  # libtool.m4 prior to version 2.4.7 invokes "/usr/bin/file", and is vendored into many ./configure scripts
> +  fixPathToUsrBinFileInConfigureScriptIfNecessary =
> +    if stdenv.hostPlatform.needsLibtoolUsrBinFileFix (stdenv.hostPlatform != stdenv.buildPlatform)
> +    then [ fixPathToUsrBinFileInConfigureScript ]
> +    else [ ];

> This diff has recently been updated.

I sometimes get that, too. I don't know why but it is always fine to just copy the suggestions and apply it locally and then push it.
