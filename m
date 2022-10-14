From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: Don't use systemd with clang
Date: Fri, 14 Oct 2022 17:31:18 +0000
Message-ID: <195977.rc995983746@nixpkgs.nixlore.dev>
In-Reply-To: <195977.patch.604de5265e19@nixpkgs.nixlore.dev>
References: <195977@nixpkgs.nixlore.dev> <195977.patch.604de5265e19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195977#discussion_r995983746
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -4,7 +4,9 @@
>  , fetchurl
>  , pkg-config
>  , expat
> -, enableSystemd ? stdenv.isLinux && !stdenv.hostPlatform.isStatic
> +, enableSystemd ? stdenv.isLinux
> +    && !stdenv.hostPlatform.isStatic
> +    && !stdenv.cc.isClang

What error do you get in your build with clang? Does it happen on x86_64-linux?
