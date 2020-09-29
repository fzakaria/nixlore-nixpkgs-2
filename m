From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: use the same wxGTK version for KiCad and for wxPython
Date: Tue, 29 Sep 2020 05:48:19 +0000
Message-ID: <98634.rc496432326@nixpkgs.nixlore.dev>
In-Reply-To: <98634.rc494300781@nixpkgs.nixlore.dev>
References: <98634@nixpkgs.nixlore.dev> <98634.rc494300781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98634#discussion_r496432326
X-GitHub-Login: hannesweisbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kicad/default.nix b/pkgs/applications/science/electronics/kicad/default.nix
> @@ -27,13 +27,19 @@ let
>  
>    wxGTK = if (stable)
>      # wxGTK3x may default to withGtk2 = false, see #73145
> -    then wxGTK30.override { withGtk2 = false; }
> +    then wxGTK30.override {
> +      withGtk2 = false;
> +      withWebKit = true;

"Something like" means "properly guarded" ;)

I'm currently using:

```
assert scriptingSupport -> stable;
[…]
python = python3;
wxPython = python.pkgs.wxPython_4_0;

wxGTK = if (scriptingSupport)
    # build Kicad with same wxWidgets as wxPython, see #98634
    then wxPython.wxGTK
    else if (stable)
    # wxGTK3x may default to withGtk2 = false, see #73145
    then wxGTK30.override { withGtk2 = false; }
    # wxGTK31 currently introduces an issue with opening the python interpreter in pcbnew
    # but brings high DPI support?
    else wxGTK31.override { withGtk2 = false; };
```

(#97101 changes `wxPython.wxGTK` to `wxPython.wxwidgets`.)

I don't yet if I can do: `assert scriptingSupport -> stdenv.lib.versionAtLeast python3.pkgs.wxPython_4_0.wxGTK.version "3.0"`

**Edit**: I've updated the PR in this regard. The original code clearly wasn't correct.
