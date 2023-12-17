From: "PowerUser64" <PowerUser64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plugdata: init at 0.8.0
Date: Sun, 17 Dec 2023 15:47:05 +0000
Message-ID: <253056.rc1429195396@nixpkgs.nixlore.dev>
In-Reply-To: <253056.rc1429173537@nixpkgs.nixlore.dev>
References: <253056@nixpkgs.nixlore.dev> <253056.rc1429173537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253056#discussion_r1429195396
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/plugdata/default.nix b/pkgs/applications/audio/plugdata/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +    xorg.libX11
> +    xorg.libXrandr
> +    xorg.libXinerama
> +    xorg.libXext
> +    xorg.libXcursor
> +    xorg.libXrender
> +  ])}";
> +  dontPatchELF = true; # needed or nix will try to optimize the binary by removing "useless" rpath

Yeah, without these two things (`env.NIX_LDFLAGS` and `dontPatchELF`), a few things in the application won't work. The most noticeable one is dragging tabs outside of the main window (to move them to a new one) makes them invisible once they leave the boarder of the window.

![image](https://github.com/NixOS/nixpkgs/assets/24578572/788fe037-0b0b-4548-8ecb-40c189f24ba0)

Also, if the application has a titlebar (like when running as a plugin inside a DAW), it will think the cursor is offset from where it really is.

There are a few other things that happen, but these are the most notable. From what I've seen, these things apply to all applications that use the JUCE framework.
