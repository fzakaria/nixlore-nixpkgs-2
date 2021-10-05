From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hushboard: init at 2021-03-17
Date: Tue, 05 Oct 2021 21:33:56 +0000
Message-ID: <140682.rc722724041@nixpkgs.nixlore.dev>
In-Reply-To: <140682.patch.0b4c16d22904@nixpkgs.nixlore.dev>
References: <140682@nixpkgs.nixlore.dev> <140682.patch.0b4c16d22904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140682#discussion_r722724041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/hushboard/default.nix b/pkgs/applications/audio/hushboard/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    pycairo
> +    pygobject3
> +    six
> +    xlib
> +  ];
> +
> +  postPatch = ''
> +    sed -i "s@ctypes.util.find_library('libpulse') or 'libpulse.so.0'@'${libpulseaudio}/lib/libpulse.so.0'@" hushboard/_pulsectl.py

Please use substituteInPlace
