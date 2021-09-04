From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] [WIP] Qt 5.15 static build, help needed
Date: Sat, 04 Sep 2021 20:54:31 +0000
Message-ID: <136107.rc702327487@nixpkgs.nixlore.dev>
In-Reply-To: <136107.rc702262683@nixpkgs.nixlore.dev>
References: <136107@nixpkgs.nixlore.dev> <136107.rc702262683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136107#discussion_r702327487
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -77,35 +77,251 @@ self: super: let
> [...]
>    perl = super.perl.override {
>      # Don’t use new stdenv zlib because
>      # it doesn’t like the --disable-shared flag
>      stdenv = super.stdenv;
>    };
>  
> +  shared-mime-info = super.shared-mime-info.overrideAttrs (old: {
> +    NIX_MESON_DEPENDENCY_STATIC = true;

I will add this logic in the makeStaticLibraries adapter. BTW I don't  know why it's called like that because it's applied to both libraries and executables.
