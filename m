From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curlHTTP3: enable darwin build
Date: Thu, 03 Feb 2022 17:52:13 +0000
Message-ID: <158008.rc798825736@nixpkgs.nixlore.dev>
In-Reply-To: <158008.rc798785200@nixpkgs.nixlore.dev>
References: <158008@nixpkgs.nixlore.dev> <158008.rc798785200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158008#discussion_r798825736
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

I did a quick search on the Nixpkgs GitHub issues and the requirement doesn't seem commonplace.
