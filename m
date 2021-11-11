From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime-music: 0.11.14 -> 0.11.16
Date: Thu, 11 Nov 2021 07:23:12 +0000
Message-ID: <145461.rc747258833@nixpkgs.nixlore.dev>
In-Reply-To: <145461.patch.32bd7aaf320a@nixpkgs.nixlore.dev>
References: <145461@nixpkgs.nixlore.dev> <145461.patch.32bd7aaf320a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145461#discussion_r747258833
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
> @@ -57,21 +57,17 @@ python3Packages.buildPythonApplication rec {
>     ++ lib.optional serverSupport bottle
>    ;
>  
> -  postPatch = ''
> -    sed -i "/--cov/d" setup.cfg
> -    sed -i "/--no-cov-on-fail/d" setup.cfg
> -  '';
> -

Running coverage-related parts don't add value for us. Please revert the removal.
