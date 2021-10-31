From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-server: 3.9.0 -> 3.12.0
Date: Sun, 31 Oct 2021 22:13:26 +0000
Message-ID: <143930.rc739883454@nixpkgs.nixlore.dev>
In-Reply-To: <143930.patch.5e1324e48a7a@nixpkgs.nixlore.dev>
References: <143930@nixpkgs.nixlore.dev> <143930.patch.5e1324e48a7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143930#discussion_r739883454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/code-server/default.nix b/pkgs/servers/code-server/default.nix
> @@ -43,12 +43,43 @@ in stdenv.mkDerivation rec {
> [...]
>    yarnCache = stdenv.mkDerivation {
>      name = "${pname}-${version}-${system}-yarn-cache";
>      inherit src;
> -    nativeBuildInputs = [ yarn' git ];
> +    nativeBuildInputs = [ yarn' git cacert ];
>      buildPhase = ''
>        export HOME=$PWD
> +      export GIT_SSL_CAINFO="${cacert}/etc/ssl/certs/ca-bundle.crt"

That shouldn't be required.
