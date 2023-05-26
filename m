From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdude: always build documentation on Linux
Date: Fri, 26 May 2023 21:53:06 +0000
Message-ID: <233836.rc1207407814@nixpkgs.nixlore.dev>
In-Reply-To: <233836.rc1207394858@nixpkgs.nixlore.dev>
References: <233836@nixpkgs.nixlore.dev> <233836.rc1207394858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233836#discussion_r1207407814
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/avrdude/default.nix b/pkgs/development/embedded/avrdude/default.nix
> @@ -16,10 +14,14 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-pGjOefWnf11kG/zFGwYGet1OjAhKsULNGgh6vqvIQ7c=";
>    };
>  
> -  nativeBuildInputs = [ cmake bison flex ];
> +  nativeBuildInputs = [ cmake bison flex ] ++ lib.optionals enableDocs [

Sorry, it's getting late here.
