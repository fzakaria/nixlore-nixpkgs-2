From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: fix static build
Date: Thu, 25 Nov 2021 23:44:55 +0000
Message-ID: <147429.rc757159887@nixpkgs.nixlore.dev>
In-Reply-To: <147429.patch.9a57309c8283@nixpkgs.nixlore.dev>
References: <147429@nixpkgs.nixlore.dev> <147429.patch.9a57309c8283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147429#discussion_r757159887
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -32,15 +35,22 @@ stdenv.mkDerivation rec {
>      # Also applied upstream in https://gitlab.freedesktop.org/dbus/dbus/-/merge_requests/189,
>      # expected in version 1.14
>      ./docs-reproducible-ids.patch
> -  ] ++ (lib.optional stdenv.isSunOS ./implement-getgrouplist.patch);
> +  ] ++ (lib.optional stdenv.isSunOS ./implement-getgrouplist.patch)
> +    # AC_PATH_XTRA doesn't seem to find X11 libs even though libX11 seems
> +    # to provide valid pkg-config files. This replace AC_PATH_XTRA with
> +    # PKG_CHECK_MODULES

Could you include a link to the upstream MR?
