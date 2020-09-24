From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: use the same wxGTK version for KiCad and for wxPython
Date: Thu, 24 Sep 2020 13:42:21 +0000
Message-ID: <98634.rc494326862@nixpkgs.nixlore.dev>
In-Reply-To: <98634.rc494300781@nixpkgs.nixlore.dev>
References: <98634@nixpkgs.nixlore.dev> <98634.rc494300781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98634#discussion_r494326862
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

No, just copied from https://github.com/NixOS/nixpkgs/blob/2165e5a4a18060822cc1fd088ce7907944acbad6/pkgs/top-level/python-packages.nix#L7525
I took that as "wxPython_4_0 requires WebKit support", so it actually should not be anything "additional".

I think wxPython_4_0 should check if the  passed-in wxGTK actually has all features enabled it needs. But I'm not sure. Or wxPython should `passthru` its version of wxGTK. I don't know which is more appropriate here. Probably both.
