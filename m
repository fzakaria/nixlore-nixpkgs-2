From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging-next] wip: gst_all_1.*: fix builds
Date: Sun, 06 Feb 2022 19:02:45 +0000
Message-ID: <158280.rc800220323@nixpkgs.nixlore.dev>
In-Reply-To: <158280.patch.d2f275f603ef@nixpkgs.nixlore.dev>
References: <158280@nixpkgs.nixlore.dev> <158280.patch.d2f275f603ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158280#discussion_r800220323
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webrtc-audio-processing/default.nix b/pkgs/development/libraries/webrtc-audio-processing/default.nix
> @@ -1,19 +1,34 @@
> [...]
> -  patchPhase = lib.optionalString stdenv.hostPlatform.isMusl ''
> +  patchPhase = ''
> +    # this is just incorrect upstream
> +    # see https://gitlab.freedesktop.org/pulseaudio/webrtc-audio-processing/-/issues/4
> +    substituteInPlace meson.build \
> +      --replace "absl_flags_registry" "absl_flags_reflection"
> +    '' + lib.optionalString stdenv.hostPlatform.isMusl ''
>      substituteInPlace webrtc/base/checks.cc --replace 'defined(__UCLIBC__)' 1

This file does not seem to exist.
