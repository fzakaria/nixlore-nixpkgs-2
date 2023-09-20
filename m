From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Wed, 20 Sep 2023 06:24:59 +0000
Message-ID: <253218.rc1331059971@nixpkgs.nixlore.dev>
In-Reply-To: <253218.rc1316842701@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.rc1316842701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1331059971
X-GitHub-Login: spikespaz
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

I said I wouldn't remove the assertion, not that I wouldn't remove the argument.

The assertion makes it very clear that `makeWrapper` is required, and the comment explains why.

Do you think a reasonable compromise would be to put the `shellWrapper` in a let block (with comment above) and keep the assertion?
