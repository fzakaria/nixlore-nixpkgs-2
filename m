From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: use the same wxGTK version for KiCad and for wxPython
Date: Thu, 24 Sep 2020 13:04:39 +0000
Message-ID: <98634.rc494299490@nixpkgs.nixlore.dev>
In-Reply-To: <98634.patch.fa72841d944a@nixpkgs.nixlore.dev>
References: <98634@nixpkgs.nixlore.dev> <98634.patch.fa72841d944a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98634#discussion_r494299490
X-GitHub-Login: evils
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

this has the inconvenience that wxPython (at least currently) requires a specific revision of wxWidgets (known here as wxGTK)
optimally, the latest version of wxGTK would be the latest wxWidgets release (which it isn't, #95460)  
and wxPython would use that (which it doesn't, see #95462 (that removes `wxGTK` from its inputs because it builds its own that isn't exposed for use in kicad?))

i'm hoping this mess clears up a bit on a subsequent wxPython release, though i still expect it to be tied to a specific release (hopefully) version of wxWidgets.
