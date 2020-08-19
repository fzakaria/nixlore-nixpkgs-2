From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appmenu-gtk-module: init at 0.7.6
Date: Wed, 19 Aug 2020 14:08:58 +0000
Message-ID: <95412.rc473058079@nixpkgs.nixlore.dev>
In-Reply-To: <95412.rc471446478@nixpkgs.nixlore.dev>
References: <95412@nixpkgs.nixlore.dev> <95412.rc471446478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95412#discussion_r473058079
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

I would just do `cd subprojects/appmenu-gtk-module` in `preConfigure`. Unfortunately, the `sourceRoot` is too finicky. That will allow us to use regulat patches.

Yes, the error is because Nix builds packages in a sandbox without access to internet by default. Add `docbook-xsl-nons` to `nativeBuildInputs` to make the needed file available.
