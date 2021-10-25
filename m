From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coqeal: master, add dependency
Date: Mon, 25 Oct 2021 13:31:58 +0000
Message-ID: <142858.rc735602432@nixpkgs.nixlore.dev>
In-Reply-To: <142858.rc735599304@nixpkgs.nixlore.dev>
References: <142858@nixpkgs.nixlore.dev> <142858.rc735599304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142858#discussion_r735602432
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coqeal/default.nix b/pkgs/development/coq-modules/coqeal/default.nix
> @@ -19,7 +20,9 @@ with lib; mkCoqDerivation {
>    release."1.0.3".sha256 = "0hc63ny7phzbihy8l7wxjvn3haxx8jfnhi91iw8hkq8n29i23v24";
>  
>    extraBuildInputs = [ which ];
> -  propagatedBuildInputs = [ mathcomp.algebra bignums paramcoq multinomials ];
> +  propagatedBuildInputs =
> +    [ mathcomp.algebra bignums paramcoq multinomials ]
> +    ++ (if version == "master" then [ mathcomp-real-closed ] else []);

Ok, let's do that
