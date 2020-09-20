From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.parse: 1.16.0 -> 1.18.0, python-docx: run behave tests
Date: Sun, 20 Sep 2020 15:31:22 +0000
Message-ID: <97737.rc491702541@nixpkgs.nixlore.dev>
In-Reply-To: <97737.patch.b6d783c972fa@nixpkgs.nixlore.dev>
References: <97737@nixpkgs.nixlore.dev> <97737.patch.b6d783c972fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97737#discussion_r491702541
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/behave/default.nix b/pkgs/development/python-modules/behave/default.nix
> @@ -16,22 +16,20 @@ buildPythonApplication rec {
> [...]
>    propagatedBuildInputs = [ colorama cucumber-tag-expressions parse parse-type six ];
>  
>    postPatch = ''
>      patchShebangs bin
>    '';
>  
> -  doCheck = true;
> +  disabledTests = stdenv.lib.optionals stdenv.isDarwin [ "test_step_decorator_async_run_until_complete" ];

do you mind adding a comment as to why disabling this test is necessary?
