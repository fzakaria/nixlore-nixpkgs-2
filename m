From: "hannesweisbach" <hannesweisbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: use the same wxGTK version for KiCad and for wxPython
Date: Thu, 24 Sep 2020 13:51:40 +0000
Message-ID: <98634.rc494336686@nixpkgs.nixlore.dev>
In-Reply-To: <98634.rc494299490@nixpkgs.nixlore.dev>
References: <98634@nixpkgs.nixlore.dev> <98634.rc494299490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98634#discussion_r494336686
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

Ah. I just saw your link to (https://gitlab.com/kicad/code/kicad/-/issues/4431) in #95462. So that answers that.
