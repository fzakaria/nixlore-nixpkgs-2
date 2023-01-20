From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zydis: split zycore into separate derivation
Date: Fri, 20 Jan 2023 17:21:47 +0000
Message-ID: <211791.rc1082860174@nixpkgs.nixlore.dev>
In-Reply-To: <211791.patch.08fc58fc6008@nixpkgs.nixlore.dev>
References: <211791@nixpkgs.nixlore.dev> <211791.patch.08fc58fc6008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211791#discussion_r1082860174
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/zydis/default.nix b/pkgs/development/libraries/zydis/default.nix
> @@ -12,19 +35,33 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DCMAKE_INSTALL_INCLUDEDIR=include"
>    ];
>  
> +
> +  doCheck = true;
> +  checkInputs = [ python3 ];
> +  checkPhase = ''
> +    (cd ../tests && python3 ./regression.py test ../build/ZydisInfo)

Use pushd / popd instead of subshell.
