From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tokenizers: fix darwin build
Date: Tue, 30 Nov 2021 00:27:31 +0000
Message-ID: <147807.rc758838272@nixpkgs.nixlore.dev>
In-Reply-To: <147807.rc758663088@nixpkgs.nixlore.dev>
References: <147807@nixpkgs.nixlore.dev> <147807.rc758663088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147807#discussion_r758838272
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokenizers/default.nix b/pkgs/development/python-modules/tokenizers/default.nix
> @@ -72,6 +74,10 @@ in buildPythonPackage rec {
>      rust.rustc
>    ]);
>  
> +  buildInputs = lib.optionals stdenv.isDarwin [

There are pros and cons to both options. I went with what I saw when grep'ing "libiconv". We can refactor things once there is a clear guidance (e.g. from discussions such as #122416)
