From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feedbackd: support cross-compilation
Date: Fri, 03 Jun 2022 03:01:30 +0000
Message-ID: <175998.rc888572911@nixpkgs.nixlore.dev>
In-Reply-To: <175998.patch.56651dbdda39@nixpkgs.nixlore.dev>
References: <175998@nixpkgs.nixlore.dev> <175998.patch.56651dbdda39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175998#discussion_r888572911
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/feedbackd/default.nix b/pkgs/applications/misc/feedbackd/default.nix
> @@ -32,7 +32,8 @@ stdenv.mkDerivation rec {
>    # only a Debian package release that is tagged in the upstream repo
>    version = "0.0.0+git20220520";
>  
> -  outputs = [ "out" "dev" "devdoc" ];
> +  outputs = [ "out" "dev" ]
> +    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [ "devdoc" ];

Is there an issue/PR tracking what it would take for us to be able to remove this conditional? Can that link be added as TODO, so it's clear how we can later remove the conditional?
