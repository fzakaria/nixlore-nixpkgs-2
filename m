From: "nbren12" <nbren12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python37Packages.tensorflow-bin_2: fix tensorflow-bin_2 on mac
Date: Thu, 22 Apr 2021 03:34:26 +0000
Message-ID: <116496.rc618056210@nixpkgs.nixlore.dev>
In-Reply-To: <116496.rc609154512@nixpkgs.nixlore.dev>
References: <116496@nixpkgs.nixlore.dev> <116496.rc609154512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116496#discussion_r618056210
X-GitHub-Login: nbren12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-auth/default.nix b/pkgs/development/python-modules/google-auth/default.nix
> @@ -41,6 +42,14 @@ buildPythonPackage rec {
>      "google.oauth2"
>    ];
>  
> +  disabledTests = lib.optionals stdenv.isDarwin [

`__darwinAllowLocalNetworking = true;` works so I removed the manually disabled commits.
