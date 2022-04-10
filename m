From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add espeakup and pyttsx3 packages
Date: Sun, 10 Apr 2022 07:14:24 +0000
Message-ID: <168089.rc846728070@nixpkgs.nixlore.dev>
In-Reply-To: <168089.patch.70a72c0c4980@nixpkgs.nixlore.dev>
References: <168089@nixpkgs.nixlore.dev> <168089.patch.70a72c0c4980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168089#discussion_r846728070
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/accessibility/espeakup/default.nix b/pkgs/applications/accessibility/espeakup/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
> +
> +  nativeBuildInputs = [ meson ninja pkg-config cmake ];
> +
> +  buildInputs = [ espeak-ng alsa-lib systemd ];
> +
> +  mesonFlags = [ "-Dman=disabled" ];

Apparently, original ronn is unmaintained and this requires a [fork](https://github.com/apjanke/ronn-ng). Could you please add a comment with explanation?

```suggestion
  mesonFlags = [
    # depends on fork of ronn not available in Nixpkgs
    "-Dman=disabled"
  ];
```
