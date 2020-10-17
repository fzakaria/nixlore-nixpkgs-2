From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.Theano: add pythonImportsCheck
Date: Sat, 17 Oct 2020 22:39:35 +0000
Message-ID: <100867.rc506991393@nixpkgs.nixlore.dev>
In-Reply-To: <100867.rc506990987@nixpkgs.nixlore.dev>
References: <100867@nixpkgs.nixlore.dev> <100867.rc506990987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100867#discussion_r506991393
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/Theano/default.nix b/pkgs/development/python-modules/Theano/default.nix
> @@ -68,7 +68,9 @@ in buildPythonPackage rec {
>        --replace 'StrParam(default_dnn_base_path)' 'StrParam('\'''${cudnn}'\''')'
>    '';
>  
> -  preCheck = ''
> +  # needs to be postFixup so it runs before pythonImportsCheck even when

Bah. Well spotted. The comment's right, code's wrong. Fixed.
