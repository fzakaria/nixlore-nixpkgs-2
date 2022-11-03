From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] barman: fix build on darwin
Date: Thu, 03 Nov 2022 11:36:45 +0000
Message-ID: <199276.rc1012788062@nixpkgs.nixlore.dev>
In-Reply-To: <199276.rc1012787156@nixpkgs.nixlore.dev>
References: <199276@nixpkgs.nixlore.dev> <199276.rc1012787156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199276#discussion_r1012788062
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/barman/default.nix b/pkgs/tools/misc/barman/default.nix
> @@ -34,6 +35,9 @@ python3Packages.buildPythonApplication rec {
>    ];
>  
>    disabledTests = [
> +    # FsOperationFailed
> +    "test_get_file_mode"
> +  ] ++ lib.optionals stdenv.isDarwin [

Oh my fault!
