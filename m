From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Fri, 14 Jul 2023 17:54:04 +0000
Message-ID: <242681.rc1263996106@nixpkgs.nixlore.dev>
In-Reply-To: <242681.patch.df21f9e39c90@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.patch.df21f9e39c90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1263996106
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +
> +  # Crystal compiler has a strange issue with OpenSSL. The project will not compile due to
> +  # main_module:(.text+0x6f0): undefined reference to `SSL_library_init'
> +  # There is an explanation for this https://danilafe.com/blog/crystal_nix_revisited/
> +  # Shortly, adding pkg-config to buildInputs along with openssl fixes the issue.
> +
> +  nativeBuildInputs = [ wrapGAppsHook4 pkg-config ];

```suggestion
  nativeBuildInputs = [ wrapGAppsHook4 pkg-config ]
    ++ lib.optionals stdenv.isDarwin [ desktopToDarwinBundle ];
```
