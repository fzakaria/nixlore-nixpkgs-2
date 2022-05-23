From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box64: init at 0.1.8
Date: Mon, 23 May 2022 05:41:20 +0000
Message-ID: <173987.rc879040971@nixpkgs.nixlore.dev>
In-Reply-To: <173987.rc878915399@nixpkgs.nixlore.dev>
References: <173987@nixpkgs.nixlore.dev> <173987.rc878915399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173987#discussion_r879040971
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/box64/default.nix b/pkgs/applications/emulators/box64/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    python3
> +  ];
> +
> +  cmakeFlags = [
> +    "-DNOGIT=1"
> +    "-DCMAKE_BUILD_TYPE=RelWithDebInfo"

In generell I like the idea of shipping debug symbols with optimized binaries to make debugging easier. In the case of nixpkgs I agree with you: It shouldn't change anything really but it also  doesn't make sense to first include Debug symbols to have them removed later..

I did a comparison of `Release` and `RelWithDebInfo`. The size of the binary with `Release` is 4 MB, with `RelWithDebInfo` it is 3,8MB. I don't know why the size is smaller with the debug symbols, but :shrug:

In any case, I switched the to  `Release` here
