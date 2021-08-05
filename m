From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catt: relax click dependency
Date: Thu, 05 Aug 2021 21:00:39 +0000
Message-ID: <132817.rc683784232@nixpkgs.nixlore.dev>
In-Reply-To: <132817.patch.4be43bf7eddb@nixpkgs.nixlore.dev>
References: <132817@nixpkgs.nixlore.dev> <132817.patch.4be43bf7eddb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132817#discussion_r683784232
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/catt/default.nix b/pkgs/applications/video/catt/default.nix
> @@ -19,6 +19,11 @@ buildPythonApplication rec {
>      youtube-dl
>    ];
> 
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace 'Click>=7.1.2,<8' 'click' \

`click>8` contains breaking changes. It would probably be better to override `click`.
