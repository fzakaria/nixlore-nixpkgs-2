From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: use the same wxGTK version for KiCad and for wxPython
Date: Thu, 24 Sep 2020 18:38:21 +0000
Message-ID: <98634.rc494533226@nixpkgs.nixlore.dev>
In-Reply-To: <98634.rc494300781@nixpkgs.nixlore.dev>
References: <98634@nixpkgs.nixlore.dev> <98634.rc494300781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98634#discussion_r494533226
X-GitHub-Login: evils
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

i suspect the closest to wxPython checking its wxGTK(wxWidgets) dependency is "does it compile with this"
having wxPython build its specific wxWidgets and passing it through (and maybe, somehow, preferring that if both wxPython and wxGTK are passed into a package) is probably a fair solution
