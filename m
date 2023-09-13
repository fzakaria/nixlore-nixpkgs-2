From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Wed, 13 Sep 2023 21:43:25 +0000
Message-ID: <253218.rc1325108172@nixpkgs.nixlore.dev>
In-Reply-To: <253218.rc1316842701@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.rc1316842701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1325108172
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/prismlauncher/wrapper.nix b/pkgs/games/prismlauncher/wrapper.nix
> @@ -21,10 +25,16 @@
>  , msaClientID ? null
>  , gamemodeSupport ? stdenv.isLinux
>  , textToSpeechSupport ? stdenv.isLinux
> +, waylandSupport ? false
> +, shellWrapper ? waylandSupport

> It isn't really a redundancy, it serves a purpose. The assertion is there for good reason: while not necessary for the wrapper to function, it is for the reader figuring out how this works.

if `shellWrapper` had a use on it's own outside of documentation i'd agree, but i think an addition to the comment for `waylandSupport` would be better suited for this while being just as effective at getting the message across
