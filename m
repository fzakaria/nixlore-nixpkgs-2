From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libff: shared build on darwin
Date: Fri, 11 Dec 2020 19:50:53 +0000
Message-ID: <105937.rc541217615@nixpkgs.nixlore.dev>
In-Reply-To: <105937.patch.ed86b2fbd086@nixpkgs.nixlore.dev>
References: <105937@nixpkgs.nixlore.dev> <105937.patch.ed86b2fbd086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105937#discussion_r541217615
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libff/default.nix b/pkgs/development/libraries/libff/default.nix
> @@ -14,6 +14,10 @@ stdenv.mkDerivation rec {
>  
>    cmakeFlags = [ "-DWITH_PROCPS=Off" ];
>  
> +  postPatch = stdenv.lib.optionalString stdenv.isDarwin ''

do you mind adding a comment, so there's some context in the future
