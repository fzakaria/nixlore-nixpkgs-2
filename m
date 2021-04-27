From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add roswell.
Date: Tue, 27 Apr 2021 05:22:11 +0000
Message-ID: <120763.rc620873883@nixpkgs.nixlore.dev>
In-Reply-To: <120763.r645445375@nixpkgs.nixlore.dev>
References: <120763@nixpkgs.nixlore.dev> <120763.r645445375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120763#discussion_r620873883
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/roswell/default.nix b/pkgs/development/roswell/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    runHook preConfigure
> +    sh bootstrap && ./configure --prefix $out
> +    runHook postConfigure
> +  """;
> +
> +  postFixup = "wrapProgram $out/bin/ros --add-flags 'lisp=sbcl-bin/system' --prefix PATH ${sbcl}/bin";
> +
> +  nativeBuildInputs = [ automake gnumake gnum4 autoconf curl autoreconfHook makeWrapper ];

IIRC automake and gnumake, and a few others should already be in stdenv
