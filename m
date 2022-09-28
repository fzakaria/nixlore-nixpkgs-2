From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grpcio: 1.48.1 -> 1.49.1
Date: Wed, 28 Sep 2022 21:45:07 +0000
Message-ID: <193352.rc982887569@nixpkgs.nixlore.dev>
In-Reply-To: <193352.rc982866460@nixpkgs.nixlore.dev>
References: <193352@nixpkgs.nixlore.dev> <193352.rc982866460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193352#discussion_r982887569
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/grpcio-tools/default.nix b/pkgs/development/python-modules/grpcio-tools/default.nix
> @@ -2,15 +2,20 @@
> [...]
> 
>    outputs = [ "out" "dev" ];
> 
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace 'protobuf>=4.21.3,<5.0dev' 'protobuf'
> +  '';
> +

Rebased.
