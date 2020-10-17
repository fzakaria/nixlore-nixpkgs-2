From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Giara init
Date: Sat, 17 Oct 2020 20:27:42 +0000
Message-ID: <99188.rc506980799@nixpkgs.nixlore.dev>
In-Reply-To: <99188.patch.7a9c42d68656@nixpkgs.nixlore.dev>
References: <99188@nixpkgs.nixlore.dev> <99188.patch.7a9c42d68656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99188#discussion_r506980799
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/giara/default.nix b/pkgs/applications/networking/giara/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  };
> +in
> +
> +stdenv.mkDerivation {
> +  inherit pname version src;
> +
> +  nativeBuildInputs = with pkgs; [
> +    meson pkg-config cmake ninja python3 python3Packages.wrapPython wrapGAppsHook

Are you sure `cmake` is needed? Meson supports it for finding dependencies but typically, `pkg-config` will be sufficient.
