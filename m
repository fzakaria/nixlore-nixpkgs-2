From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Tue, 18 Aug 2020 22:18:43 +0000
Message-ID: <95412.rc472524984@nixpkgs.nixlore.dev>
In-Reply-To: <95412.rc471446478@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev> <95412.rc471446478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#discussion_r472524984
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/appmenu-gtk-module/default.nix b/pkgs/applications/misc/appmenu-gtk-module/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      url = "https://raw.githubusercontent.com/archlinux/svntogit-community/packages/appmenu-gtk-module/trunk/80-appmenu-gtk-module";
> +      sha256 = "1g4zjqnr89achb8k97j26f0dl8wy7afm4dbdmmq60mdqlx76q02c";
> +};
> +in
> +stdenv.mkDerivation {
> +  pname = "appmenu-gtk-module";
> +  version = "0.7.3.2";
> +  src = fetchFromGitLab {

Looks like the docs are no longer installed: https://gitlab.com/vala-panel-project/vala-panel-appmenu/-/commit/bb3e3b3bc4875b120e64a62e374b02ddf23771e3

Try applying the following patch using `fetchpatch`:

https://gitlab.com/vala-panel-project/vala-panel-appmenu/commit/7bc0ae409f8878dfe81b913564e20296b9593407.patch

(relevant MR: https://gitlab.com/vala-panel-project/vala-panel-appmenu/merge_requests/251)

And then enable it using `-Dgtk_doc=true` in `mesonFlags`.
