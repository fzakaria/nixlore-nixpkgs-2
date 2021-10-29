From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkpasswd: Include support for more hash methods
Date: Fri, 29 Oct 2021 16:38:39 +0000
Message-ID: <143661.rc739387131@nixpkgs.nixlore.dev>
In-Reply-To: <143661.rc739289385@nixpkgs.nixlore.dev>
References: <143661@nixpkgs.nixlore.dev> <143661.rc739289385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143661#discussion_r739387131
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/mkpasswd/default.nix b/pkgs/tools/security/mkpasswd/default.nix
> @@ -1,11 +1,11 @@
> [...]
>  
>  stdenv.mkDerivation {
>    name = "mkpasswd-${whois.version}";
>  
>    src = whois.src;
>  
> -  nativeBuildInputs = [ perl ];
> +  nativeBuildInputs = [ libxcrypt perl pkg-config ];

So I do believe this is correct given the output of `ldd`. However, what is that best way to see this actually fail? I tried with `nix-shell --pure` but it still worked.
