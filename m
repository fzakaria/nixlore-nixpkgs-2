From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: install missing tools
Date: Tue, 31 Aug 2021 22:19:38 +0000
Message-ID: <136174.rc699711155@nixpkgs.nixlore.dev>
In-Reply-To: <136174.rc699691942@nixpkgs.nixlore.dev>
References: <136174@nixpkgs.nixlore.dev> <136174.rc699691942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136174#discussion_r699711155
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
> @@ -23,8 +27,13 @@ stdenv.mkDerivation rec {
>      })
>    ];
>  
> +  postPatch = ''
> +    sed -i -E "0,/import api_pb2/ s//from google.protobuf import api_pb2/" vendor/avb/aftltool.py

Ok, that also explains the sed expression then, thanks! Using e.g. `s/^import api_pb2$/from google.protobuf import api_pb2/` should also work then but it's fine either way.
