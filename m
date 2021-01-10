From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan2: add aarch64-linux to platforms
Date: Sun, 10 Jan 2021 08:28:05 +0000
Message-ID: <108892.rc554531159@nixpkgs.nixlore.dev>
In-Reply-To: <108892.rc554495620@nixpkgs.nixlore.dev>
References: <108892@nixpkgs.nixlore.dev> <108892.rc554495620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108892#discussion_r554531159
X-GitHub-Login: danieldk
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

That gives a list in a list, I guess you'd want something like:

```
platforms = platforms.linux ++ platforms.darwin;
```

(Or `x86_64-darwin` specifically if you believe it wouldn't build on macOS AArch64.).

Of course, you may as well use `platforms.all` then as well (do we really support anything else than Linux and Darwin currently?).
