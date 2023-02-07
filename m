From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-casts: build from source
Date: Tue, 07 Feb 2023 19:32:53 +0000
Message-ID: <214678.rc1099110581@nixpkgs.nixlore.dev>
In-Reply-To: <214678.rc1099061605@nixpkgs.nixlore.dev>
References: <214678@nixpkgs.nixlore.dev> <214678.rc1099061605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214678#discussion_r1099110581
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pocket-casts/default.nix b/pkgs/applications/audio/pocket-casts/default.nix
> @@ -1,57 +1,59 @@
> [...]
>    meta = with lib; {
>      description = "Pocket Casts webapp, packaged for the Linux Desktop";
>      homepage = "https://github.com/felicianotech/pocket-casts-desktop-app";
> -    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license = licenses.mit;
>      maintainers = with maintainers; [ wolfangaukang ];
> -    platforms = [ "x86_64-linux" ];
> +    platforms = [ platforms.unix ];

> While this package does build a functional darwin executable, I would expect there to be an actual MacOS Application output instead.

Wouldn't it be a better idea to set it as `platforms.linux` instead? I don't really want to ensure an application works in a platform I can't test.
