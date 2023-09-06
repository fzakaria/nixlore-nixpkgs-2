From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prismlauncher: support for glfw-wayland at runtime
Date: Wed, 06 Sep 2023 07:17:46 +0000
Message-ID: <253218.rc1316842701@nixpkgs.nixlore.dev>
In-Reply-To: <253218.patch.67d39bf14948@nixpkgs.nixlore.dev>
References: <253218@nixpkgs.nixlore.dev> <253218.patch.67d39bf14948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253218#discussion_r1316842701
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

referencing the second part of [this](https://github.com/NixOS/nixpkgs/pull/253218#issuecomment-1705738356) comment. i don't see a reason to make this a specific override when makeWrapper could just be appended to nativeBuildInputs by those who override the package - which would honestly be the  only group of people with a reason to use this in the first place
