From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxen: init at 9.1.3
Date: Fri, 09 Jul 2021 17:42:21 +0000
Message-ID: <129573.rc667114182@nixpkgs.nixlore.dev>
In-Reply-To: <129573.rc665785454@nixpkgs.nixlore.dev>
References: <129573@nixpkgs.nixlore.dev> <129573.rc665785454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129573#discussion_r667114182
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/unbound/default.nix b/pkgs/tools/networking/unbound/default.nix
> @@ -37,7 +37,8 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ makeWrapper ];
>  
> -  buildInputs = [ openssl nettle expat libevent ]
> +  propagatedBuildInputs = [ libevent ];

The unbound pkgconfig says:
Requires.private:   libcrypto libssl libevent

Maybe its pkgconfig is wrong (meant for static lib). Likely I already had openssl and I missed simply libevent here, so I added it.
Should I add openssl to propagated? I don't want to patch its pkgconfig.
