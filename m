From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curlHTTP3: enable darwin build
Date: Thu, 03 Feb 2022 17:46:38 +0000
Message-ID: <158008.rc798821031@nixpkgs.nixlore.dev>
In-Reply-To: <158008.rc798785200@nixpkgs.nixlore.dev>
References: <158008@nixpkgs.nixlore.dev> <158008.rc798785200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158008#discussion_r798821031
X-GitHub-Login: midchildan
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

My bad, I got confused about the origin of this requirement. I mistakenly recalled this as a Nixpkgs thing, but it was actually a requirement of the nghttp3/ngtcp2 build script:

https://github.com/ngtcp2/nghttp3/blob/484c40cc3b7414e484628e5e12532199fd2e3cb9/configure.ac#L122-L132
