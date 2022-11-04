From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barman: fix build on darwin
Date: Fri, 04 Nov 2022 05:10:26 +0000
Message-ID: <199276.rc1013617667@nixpkgs.nixlore.dev>
In-Reply-To: <199276.rc1012800427@nixpkgs.nixlore.dev>
References: <199276@nixpkgs.nixlore.dev> <199276.rc1012800427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199276#discussion_r1013617667
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/barman/default.nix b/pkgs/tools/misc/barman/default.nix
> @@ -36,6 +37,9 @@ python3Packages.buildPythonApplication rec {
>    disabledTests = [
>      # Assertion error
>      "test_help_output"
> +  ] ++ lib.optionals stdenv.isDarwin [

`python3Packages.stdenv` evals to a stdenv for me.
