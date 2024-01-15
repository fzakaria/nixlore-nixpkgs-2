From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: remove multiple outputs
Date: Mon, 15 Jan 2024 19:19:42 +0000
Message-ID: <133542.rc1452689579@nixpkgs.nixlore.dev>
In-Reply-To: <133542.rc1452670974@nixpkgs.nixlore.dev>
References: <133542@nixpkgs.nixlore.dev> <133542.rc1452670974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133542#discussion_r1452689579
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
> @@ -1,100 +1,18 @@
> [...]
> -    gtk2 = { bin = "gtk-2"; flag = "gtk2"; buildInputs = [ gtk2 ]; };
> -    gnome3 = { bin = "gnome3"; flag = "gnome3"; buildInputs = [ gcr ]; nativeBuildInputs = [ wrapGAppsHook ]; };
> -    qt = { bin = "qt"; flag = "qt"; buildInputs = [ qtbase ]; nativeBuildInputs = [ wrapQtAppsHook ]; };
> -    emacs = { bin = "emacs"; flag = "emacs"; buildInputs = []; };
> -  };
> -
> +  buildPinentry = pinentryExtraPname: buildFlavors:
> +    callPackage ./generic.nix {

Thanks, was indeed an issue. I changed that very late and didn't test properly again. Now all in one file again.
