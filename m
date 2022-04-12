From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-studio: fixing gui on tiling window managers
Date: Tue, 12 Apr 2022 19:45:21 +0000
Message-ID: <168391.rc848809933@nixpkgs.nixlore.dev>
In-Reply-To: <168391.rc848802739@nixpkgs.nixlore.dev>
References: <168391@nixpkgs.nixlore.dev> <168391.rc848802739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168391#discussion_r848809933
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
> @@ -80,6 +81,7 @@ let
>          --set-default JAVA_HOME "$out/jre" \
>          --set ANDROID_EMULATOR_USE_SYSTEM_LIBS 1 \
>          --set QT_XKB_CONFIG_ROOT "${xkeyboard_config}/share/X11/xkb" \
> +        ${if tiling_wm then "--set _JAVA_AWT_WM_NONREPARENTING 1"  else ""} \

I have not done this conditionals but another way would be to add it at the end as an `optional`.

Examples from nixpkgs:

```
57-  ''
58:   + (lib.optionalString (lisp-compiler.pname == "ecl") ''
59-     cp src/binary-ecl/maxima.fas* "$out/lib/maxima/${version}/binary-ecl/"
60-   '')
```

```
64:  ) ++ lib.optional enableCuda "-DGMX_GPU=CUDA";
```

```
39-    "--with-gmp=${lib.getDev gmp}"
40-    "--with-readline=${lib.getDev readline}"
41-  ]
42:  ++ lib.optional stdenv.isDarwin "--host=x86_64-darwin"
43:  ++ lib.optional withThread "--mt=pthread";
```

Though, not really  sure about best practices so can't help much more than pointing some of this examples.
