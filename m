From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 86Box: init at 3.11
Date: Sat, 15 Apr 2023 20:07:34 +0000
Message-ID: <224564.rc1167632079@nixpkgs.nixlore.dev>
In-Reply-To: <224564.patch.28288bfb69cb@nixpkgs.nixlore.dev>
References: <224564@nixpkgs.nixlore.dev> <224564.patch.28288bfb69cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224564#discussion_r1167632079
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/86box/default.nix b/pkgs/applications/emulators/86box/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    pcre2
> +    jack2
> +    libpcap
> +    qt5.qtbase
> +    qt5.qttools
> +  ] ++ lib.optional (stdenv.isLinux) alsa-lib
> +    ++ lib.optional (enableRtMidi) rtmidi
> +    ++ lib.optional (enableVncRenderer) libvncserver;

```suggestion
  ] ++ lib.optional stdenv.isLinux alsa-lib
    ++ lib.optional enableRtMidi rtmidi
    ++ lib.optional enableVncRenderer libvncserver;
```
those are optional
