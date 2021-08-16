From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: build missing bluetooth utilities
Date: Mon, 16 Aug 2021 18:05:25 +0000
Message-ID: <134126.rc689749316@nixpkgs.nixlore.dev>
In-Reply-To: <134126.rc689057888@nixpkgs.nixlore.dev>
References: <134126@nixpkgs.nixlore.dev> <134126.rc689057888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134126#discussion_r689749316
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -73,10 +73,16 @@ in stdenv.mkDerivation rec {
> [...]
> -    "--enable-midi"
>      "--enable-nfc"
>      "--enable-sap"
>      "--enable-sixaxis"
> +    "--enable-midi"
> +    "--enable-btpclient"
> +    "--enable-experimental"
> +    "--enable-deprecated"

>My motivation is to open unix pipe over the air using serial port profile and it seems currently there is no easy alternative tool (except --enable-deprecated).

Well that's... frustrating. (Is there an upstream issue?). What about `--enable-experimental`? Does it really belong here?
