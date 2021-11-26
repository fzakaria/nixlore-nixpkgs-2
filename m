From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: fix static build
Date: Fri, 26 Nov 2021 18:07:06 +0000
Message-ID: <147429.rc757650986@nixpkgs.nixlore.dev>
In-Reply-To: <147429.patch.9a57309c8283@nixpkgs.nixlore.dev>
References: <147429@nixpkgs.nixlore.dev> <147429.patch.9a57309c8283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147429#discussion_r757650986
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dbus/default.nix b/pkgs/development/libraries/dbus/default.nix
> @@ -32,15 +35,23 @@ stdenv.mkDerivation rec {
> [...]
> +    # AC_PATH_XTRA doesn't seem to find X11 libs even though libX11 seems
> +    # to provide valid pkg-config files. This replace AC_PATH_XTRA with
> +    # PKG_CHECK_MODULES.
> +    # MR merged cf https://gitlab.freedesktop.org/dbus/dbus/-/merge_requests/212/diffs?commit_id=23880a181e82ee7f
> +    ++ [(fetchpatch {
> +        url = "https://gitlab.freedesktop.org/dbus/dbus/-/commit/6bfaea0707ba1a7788c4b6d30c18fb094f3a1dd4.patch";
> +        sha256 = "1d8ay55n2ksw5faqx3hsdpfni3xl3gq9hnjl65073xcfnx67x8d2";
> +      })];

Might be cleaner to just move it to the section above.
