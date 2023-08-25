From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phog: init at 0.1.3
Date: Fri, 25 Aug 2023 01:10:54 +0000
Message-ID: <251249.rc1305011024@nixpkgs.nixlore.dev>
In-Reply-To: <251249.patch.b5eaa8dd4c9f@nixpkgs.nixlore.dev>
References: <251249@nixpkgs.nixlore.dev> <251249.patch.b5eaa8dd4c9f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251249#discussion_r1305011024
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/phog/default.nix b/pkgs/applications/display-managers/phog/default.nix
> @@ -0,0 +1,78 @@
> [...]
> +  # This is probably a leftover from phosh/phog fork.
> +  postPatch = ''
> +    patchShebangs build-aux/post_install.py
> +  '';
> +
> +  # DESTDIR needs to be set, but empty, in order to allow the post_install.py
> +  # script to execute and not cause meson to crash
> +  DESTDIR = "";

this isn't right. on closer look, the post_install file isn't just plugin legacy from phosh: it also [compiles schemas](https://gitlab.com/mobian1/phog/-/blob/main/build-aux/post_install.py?ref_type=heads#L12). without that, phog crashes on launch trying to access gsettings stuff.

instead of setting `DESTDIR = ""` to prevent post_install from running, adding `sed -i /phog_plugins_dir/d build-aux/post_install.py` to `postPatch` allows post_install to succeed (and compile schemas) even without the plugins.
