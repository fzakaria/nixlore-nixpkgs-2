From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: fix cross-compilation
Date: Fri, 15 Sep 2023 18:06:45 +0000
Message-ID: <255331.rc1327630614@nixpkgs.nixlore.dev>
In-Reply-To: <255331.rc1327628908@nixpkgs.nixlore.dev>
References: <255331@nixpkgs.nixlore.dev> <255331.rc1327628908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255331#discussion_r1327630614
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/parallel/default.nix b/pkgs/tools/misc/parallel/default.nix
> @@ -14,6 +14,10 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ makeWrapper ];
>    buildInputs = [ perl procps ];
>  
> +  postPatch = lib.optionalString (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    substituteInPlace Makefile.in --replace "$(DESTDIR)$(bindir)/parallel --shell-completion" "${buildPackages.parallel}/bin/parallel --shell-completion"

Done
