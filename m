From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] espanso: 0.7.3 -> 2.1.8
Date: Sat, 13 May 2023 18:43:05 +0000
Message-ID: <231062.rc1193024554@nixpkgs.nixlore.dev>
In-Reply-To: <231062.rc1192477324@nixpkgs.nixlore.dev>
References: <231062@nixpkgs.nixlore.dev> <231062.rc1192477324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231062#discussion_r1193024554
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -3,67 +3,116 @@
> [...]
> +, waylandSupport ? false
> +, testers
> +, espanso
>  }:
> -
> +let
> +  x11Support = !waylandSupport && stdenv.isLinux;
> +in

I've added a few assertions. I've opted for `waylandSupport != x11Support` to make sure `!(!waylandSupport && !x11Support)` is also covered.
