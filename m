From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] emacs: use withPgtk option more
Date: Wed, 07 Sep 2022 10:45:34 +0000
Message-ID: <189939.rc964683150@nixpkgs.nixlore.dev>
In-Reply-To: <189939.patch.bea03ac862a7@nixpkgs.nixlore.dev>
References: <189939@nixpkgs.nixlore.dev> <189939.patch.bea03ac862a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189939#discussion_r964683150
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -134,7 +135,9 @@ let emacs = stdenv.mkDerivation (lib.optionalAttrs nativeComp {
>      ++ lib.optionals withImageMagick [ imagemagick ]
>      ++ lib.optionals (stdenv.isLinux && withX) [ m17n_lib libotf ]
>      ++ lib.optional (withX && withGTK2) gtk2-x11
> -    ++ lib.optionals (withX && withGTK3) [ gtk3-x11 gsettings-desktop-schemas ]
> +    ++ lib.optional (withX && withGTK3) gtk3-x11
> +    ++ lib.optional withGTK3 gsettings-desktop-schemas

I suppose I should change this in a follow-up cherry to something like

```suggestion
    ++ lib.optional (stdenv.isLinux && withGTK3) gsettings-desktop-schemas
```

I don't have a good understanding of macOS so I could be wrong. Does this seem reasonable? If so, I'll make an additional PR onto master branch and cherry-pick that onto this branch.
