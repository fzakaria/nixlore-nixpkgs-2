From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix cross compiling extensions
Date: Mon, 21 Nov 2022 02:08:13 +0000
Message-ID: <202041.rc1027446920@nixpkgs.nixlore.dev>
In-Reply-To: <202041.patch.f5b543245026@nixpkgs.nixlore.dev>
References: <202041@nixpkgs.nixlore.dev> <202041.patch.f5b543245026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202041#discussion_r1027446920
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -187,6 +187,11 @@ let
>                sed -i '/CC_VERSION_MESSAGE/d' $rbConfig
>              ''
>            }
> +
> +          # Allow to override compiler. This is important for cross compiling as
> +          # we need to set a compiler that is different from the build one.
> +          sed -i 's/CONFIG\["CC"\] = "\(.*\)"/CONFIG["CC"] = ENV["CC"] || "\1"/'  "$rbConfig"

We cannot make this a patch to avoid it silently breaking?
