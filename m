From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: use the same wxGTK version for KiCad and for wxPython
Date: Thu, 24 Sep 2020 13:37:59 +0000
Message-ID: <98634.rc494323504@nixpkgs.nixlore.dev>
In-Reply-To: <98634.rc494299490@nixpkgs.nixlore.dev>
References: <98634@nixpkgs.nixlore.dev> <98634.rc494299490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98634#discussion_r494323504
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -27,13 +27,19 @@ let
> [...]
> +    else wxGTK31.override {
> +      withGtk2 = false;
> +      withWebKit = true;
> +    };
>  
>    python = python3;
> -  wxPython = python.pkgs.wxPython_4_0;
> +  wxPython = python.pkgs.wxPython_4_0.override { wxGTK = wxGTK; };

Hm? wxPython just uses wxGTK30, same as KiCad in the `stable = true` configuration.
Or do you mean that `stable = false` implies also `scripting = false`, so that KiCad would not depend on wxPython when KiCad is built with a newer wxGTK, i.e. 3.1.x, that does not build/work with wxPython 4.0?
#95460 is about wxGTK31, not wxGTK30, which is used for KiCad on macOS (at least currently).
#95462 is about wxPython 4.1, not 4.0, as used here.

Anyway, KiCad requires a specially patched version of wxWidgets, at least for 3.0.4., so a stock wxWidget won't work.

The "linear" way of doing things would be either wxPython checks for the correct version of wxWidgets or KiCad gets the wxWidgets version from wxPython (if scripting for KiCad is enabled).

Do you agree that the wxWidgets versions in KiCad and wxPython should match?

At least on macOS everything here builds, I don't know yet if the scripting interface of KiCad is actually working.
