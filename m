From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/textext: init at 1.8.1
Date: Tue, 06 Jul 2021 11:46:15 +0000
Message-ID: <121711.rc664481401@nixpkgs.nixlore.dev>
In-Reply-To: <121711@nixpkgs.nixlore.dev>
References: <121711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121711#discussion_r664481401
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/inkscape/extensions/textext.nix b/pkgs/applications/graphics/inkscape/extensions/textext.nix
> @@ -0,0 +1,72 @@
> [...]
> +    rev = "1.3.1";
> +    sha256 = "0sq2gwlklgz55lqxrjnivjl8lmakr2c7dm3q10xlr0slhilrs7sv";
> +  };
> +
> +  patches = [
> +    # Make sure we can point directly to pdflatex in the extension,
> +    # instead of relying on the PATH (which might not have it)
> +    (runCommand "textext-paths.patch" {} ''

Sorry, meant `substituteAll` function in Nixpkgs:

https://github.com/NixOS/nixpkgs/blob/291b3ff5af268eb7a656bb11c73f2fe535ea2170/pkgs/desktops/gnome/core/gnome-shell/default.nix#L80-L84

(Will need placeholders marked with `@` in the patch file.)
