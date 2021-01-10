From: "thelegy" <thelegy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan2: add aarch64-linux to platforms
Date: Sun, 10 Jan 2021 18:25:17 +0000
Message-ID: <108892.rc554604499@nixpkgs.nixlore.dev>
In-Reply-To: <108892.rc554495620@nixpkgs.nixlore.dev>
References: <108892@nixpkgs.nixlore.dev> <108892.rc554495620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108892#discussion_r554604499
X-GitHub-Login: thelegy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/botan/generic.nix b/pkgs/development/libraries/botan/generic.nix
> @@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
>      inherit version;
>      description = "Cryptographic algorithms library";
>      maintainers = with maintainers; [ raskin ];
> -    platforms = ["x86_64-linux" "i686-linux" "x86_64-darwin"];
> +    platforms = ["aarch64-linux" "x86_64-linux" "i686-linux" "x86_64-darwin"];

It seems like `platforms.unix` was the previous value, but the explicit list has been used instead, because it would not build under aarch64. As it now does i don't see any reason to exclude anything more, than we must, so i would like to remove the explicit list.

Would the old value of `platforms.unix` be apropiate here, or should `platforms.all` be used here? `platforms.linux ++ platforms.darwin` seems a bit arbitrary to me.
