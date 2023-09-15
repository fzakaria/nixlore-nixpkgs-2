From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: fix tiny build
Date: Fri, 15 Sep 2023 09:56:28 +0000
Message-ID: <254895.rc1327075645@nixpkgs.nixlore.dev>
In-Reply-To: <254895.rc1326987000@nixpkgs.nixlore.dev>
References: <254895@nixpkgs.nixlore.dev> <254895.rc1326987000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254895#discussion_r1327075645
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/nano/default.nix b/pkgs/applications/editors/nano/default.nix
> @@ -32,7 +32,7 @@ in stdenv.mkDerivation rec {
>      (lib.enableFeature enableTiny "tiny")
>    ];
>  
> -  postInstall = ''
> +  postInstall = if enableTiny then null else ''

Obviously, but null values aren't passed to the build environment, whereas empty strings can be.
