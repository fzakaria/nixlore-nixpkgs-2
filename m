From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.python-redis-lock: fix build on darwin
Date: Sat, 19 Jun 2021 23:41:13 +0000
Message-ID: <125460.rc654853267@nixpkgs.nixlore.dev>
In-Reply-To: <125460.rc644682146@nixpkgs.nixlore.dev>
References: <125460@nixpkgs.nixlore.dev> <125460.rc644682146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125460#discussion_r654853267
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-redis-lock/default.nix b/pkgs/development/python-modules/python-redis-lock/default.nix
> @@ -30,7 +31,7 @@ buildPythonPackage rec {
>    disabledTests = [
>      # https://github.com/ionelmc/python-redis-lock/issues/86
>      "test_no_overlap2"
> -  ];
> +  ] ++ lib.optionals stdenv.isDarwin [ "test_reset_signalizes" "test_reset_all_signalizes" ];

Fixed. Thanks!
