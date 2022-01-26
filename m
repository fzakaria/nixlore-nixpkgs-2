From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: better check that withPerl=false prevents perl reference
Date: Wed, 26 Jan 2022 19:22:59 +0000
Message-ID: <156776.rc792971667@nixpkgs.nixlore.dev>
In-Reply-To: <156776.rc792960692@nixpkgs.nixlore.dev>
References: <156776@nixpkgs.nixlore.dev> <156776.rc792960692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156776#discussion_r792971667
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -6,14 +6,9 @@
>  # Used to avoid cross compiling perl, for example, in darwin bootstrap tools.
>  # This will cause c_rehash to refer to perl via the environment, but otherwise
>  # will produce a perfectly functional openssl binary and library.
> -, withPerl ? stdenv.hostPlatform == stdenv.buildPlatform
> +, withPerl ? true

Yeah, but then you need to take care to not break things. #108170 #82924
