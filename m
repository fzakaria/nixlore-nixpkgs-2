From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python.pkgs.protobuf: Fix cpp backend
Date: Wed, 08 Dec 2021 09:30:09 +0000
Message-ID: <147016.rc764689789@nixpkgs.nixlore.dev>
In-Reply-To: <147016.rc764444447@nixpkgs.nixlore.dev>
References: <147016@nixpkgs.nixlore.dev> <147016.rc764444447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147016#discussion_r764689789
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/protobuf/default.nix b/pkgs/development/python-modules/protobuf/default.nix
> @@ -19,8 +19,6 @@ buildPythonPackage {
>    inherit disabled;
>    doCheck = doCheck && !isPy27; # setuptools>=41.4 no longer collects correctly on python2
>  
> -  outputs = [ "out" "dev" ];

I also read that currently python packages break when they have a dev output. So even if it weren't empty we probably should have dropped it. Cannot point you to the exact issue, sorry.
