From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] deltachat-desktop: init at unstable-2021-08-04
Date: Fri, 06 Aug 2021 10:59:57 +0000
Message-ID: <130561.rc684146778@nixpkgs.nixlore.dev>
In-Reply-To: <130561.patch.4d9ddc3eebd3@nixpkgs.nixlore.dev>
References: <130561@nixpkgs.nixlore.dev> <130561.patch.4d9ddc3eebd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130561#discussion_r684146778
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libdeltachat/default.nix b/pkgs/development/libraries/libdeltachat/default.nix
> @@ -1,11 +1,16 @@
> [...]
> +, CoreFoundation
> +, fixDarwinDylibNames
> +, libiconv
>  , openssl
>  , perl
>  , pkg-config
>  , rustPlatform
> +, Security

what about keeping Frameworks/darwin only dependencies grouped? e.g.
~~~nix
, CoreFoundation, Security
, libiconv
