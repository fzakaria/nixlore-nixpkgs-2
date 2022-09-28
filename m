From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] grpcio: 1.48.1 -> 1.49.1
Date: Wed, 28 Sep 2022 21:12:19 +0000
Message-ID: <193352.rc982866460@nixpkgs.nixlore.dev>
In-Reply-To: <193352.patch.e5b085809ef9@nixpkgs.nixlore.dev>
References: <193352@nixpkgs.nixlore.dev> <193352.patch.e5b085809ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193352#discussion_r982866460
X-GitHub-Login: jonringer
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

needs a rebase, looks like it's conflicting with ccce3fcb58e000354835dda97fb0183585e2a213
