From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.plyer: init at 2.0.0
Date: Thu, 09 Sep 2021 18:06:09 +0000
Message-ID: <136902.rc705581040@nixpkgs.nixlore.dev>
In-Reply-To: <136902.rc705076301@nixpkgs.nixlore.dev>
References: <136902@nixpkgs.nixlore.dev> <136902.rc705076301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136902#discussion_r705581040
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plyer/default.nix b/pkgs/development/python-modules/plyer/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  '';
> +
> +  postPatch = ''
> +    # Fixup this file to
> +    # - not assume ~/.config/user-dirs.dirs exists
> +    # - not assume it actually has stuff in it if it does exist
> +    # - return the path under HOME if user-dirs has no useful info.
> +    # - use the right name for DOCUMENTS according to the spec

Also if possible we should actually just patch with that pr using fetchpatch instead of manually doing it with a bunch of string replaces
