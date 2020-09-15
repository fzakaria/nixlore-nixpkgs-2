From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.parse: 1.16.0 -> 1.18.0, python-docx: run behave tests
Date: Tue, 15 Sep 2020 15:34:00 +0000
Message-ID: <97737.rc488764006@nixpkgs.nixlore.dev>
In-Reply-To: <97737.patch.b6d783c972fa@nixpkgs.nixlore.dev>
References: <97737@nixpkgs.nixlore.dev> <97737.patch.b6d783c972fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97737#discussion_r488764006
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/behave/default.nix b/pkgs/development/python-modules/behave/default.nix
> @@ -16,22 +16,21 @@ buildPythonApplication rec {
> [...]
>    propagatedBuildInputs = [ colorama cucumber-tag-expressions parse parse-type six ];
>  
>    postPatch = ''
>      patchShebangs bin
>    '';
>  
> -  doCheck = true;
> +  pytestFlagsArray = [ "tests/" ];

Probably redundant b/c pytest would automatically find that folder, but not important.
