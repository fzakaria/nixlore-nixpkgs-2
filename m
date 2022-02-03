From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curlHTTP3: enable darwin build
Date: Thu, 03 Feb 2022 17:12:18 +0000
Message-ID: <158008.rc798791211@nixpkgs.nixlore.dev>
In-Reply-To: <158008.rc798785200@nixpkgs.nixlore.dev>
References: <158008@nixpkgs.nixlore.dev> <158008.rc798785200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158008#discussion_r798791211
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nghttp3/default.nix b/pkgs/development/libraries/nghttp3/default.nix
> @@ -14,7 +14,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-pV1xdQa5RBz17jDINC2uN1Q+jpa2edDwqTqf8D5VU3E=";
>    };
>  
> -  nativeBuildInputs = [ autoreconfHook pkg-config cunit file ];
> +  nativeBuildInputs = [ autoreconfHook pkg-config file ];
> +  checkInputs = [ cunit ncurses ];

Should it go to `cunit.propagatedBuildInputs` then? Also, is this because of python?
