From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: 2.11.1 -> 2.13.0
Date: Wed, 20 Sep 2023 23:27:46 +0000
Message-ID: <255998.rc1332280584@nixpkgs.nixlore.dev>
In-Reply-To: <255998.patch.b44bcba394c3@nixpkgs.nixlore.dev>
References: <255998@nixpkgs.nixlore.dev> <255998.patch.b44bcba394c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255998#discussion_r1332280584
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
> @@ -395,18 +418,30 @@ let
> [...]
>        }.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
>      };
>  
>      buildAttrs = {
>        outputs = [ "out" "python" ];
>  
>        preBuild = ''
> +        # need to rebuild schemas since we use a different flatbuffers version

same comment re comments in nix strings
