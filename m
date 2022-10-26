From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add support for gnuradio on darwin
Date: Wed, 26 Oct 2022 00:05:03 +0000
Message-ID: <197639.rc1005080578@nixpkgs.nixlore.dev>
In-Reply-To: <197639.rc1004880973@nixpkgs.nixlore.dev>
References: <197639@nixpkgs.nixlore.dev> <197639.rc1004880973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197639#discussion_r1005080578
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libad9361/default.nix b/pkgs/development/libraries/libad9361/default.nix
> @@ -15,11 +15,19 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ libiio ];
>  
> +  postPatch = ''
> +    # Fix iio include path on darwin

1. See https://github.com/analogdevicesinc/libad9361-iio/blob/43643ab0ef8a3fbdb6c7595f42842f534a291664/test/auto_rate_test_hw.c#L11-L15
2. Nope, it is because we are not using `iio.Framework` but use the same directory structure as that on Linux.
3. Done.
