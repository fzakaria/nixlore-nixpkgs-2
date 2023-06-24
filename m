From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Sat, 24 Jun 2023 05:35:35 +0000
Message-ID: <239389.rc1240604920@nixpkgs.nixlore.dev>
In-Reply-To: <239389.patch.c0132f22e935@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev> <239389.patch.c0132f22e935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#discussion_r1240604920
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/sddm/default.nix b/pkgs/applications/display-managers/sddm/default.nix
> @@ -1,51 +1,23 @@
> [...]
> -    })
> -    # Fix fails to start while starting X server
> -    # See: https://github.com/sddm/sddm/pull/1324
> -    (fetchpatch {
> -      url = "https://github.com/sddm/sddm/commit/adfaa222fdfa6115ea2b320b0bbc2126db9270a5.patch";
> -      sha256 = "sha256-q/YLlAjxluzHMKUUQglLo3RyyhERQGPHXGr56+4R9VU=";
> -    })
>    ];

```suggestion
  postPatch = old.postPatch or "" + ''
    substituteInPlace src/greeter/waylandkeyboardbackend.cpp \
      --replace "/usr/share/X11/xkb/rules/evdev.xml" "${xkeyboardconfig}/share/X11/xkb/rules/evdev.xml"
  '';
```
