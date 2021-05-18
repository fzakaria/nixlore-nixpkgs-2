From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spice-vdagent: fix build error with glib > 2.68
Date: Tue, 18 May 2021 14:38:26 +0000
Message-ID: <123518.rc634448551@nixpkgs.nixlore.dev>
In-Reply-To: <123518.patch.e0e6ce7385dc@nixpkgs.nixlore.dev>
References: <123518@nixpkgs.nixlore.dev> <123518.patch.e0e6ce7385dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123518#discussion_r634448551
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/spice-vdagent/default.nix b/pkgs/applications/virtualization/spice-vdagent/default.nix
> @@ -8,6 +8,10 @@ stdenv.mkDerivation rec {
>      url = "https://www.spice-space.org/download/releases/${pname}-${version}.tar.bz2";
>      sha256 = "0n8jlc1pv6mkry161y656b1nk9hhhminjq6nymzmmyjl7k95ymzx";
>    };
> +
> +  # FIXME: May no longer be needed with spice-vdagent versions over 0.21.0
> +  NIX_CFLAGS_COMPILE = [ "-Wno-error=deprecated-declarations" ];

This is an environment variable so it should contain a string. (Required by __structuredAttrs.)
