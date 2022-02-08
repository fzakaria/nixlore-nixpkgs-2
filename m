From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] easyeffects: 6.1.3 -> 6.2.3
Date: Tue, 08 Feb 2022 16:21:34 +0000
Message-ID: <158626.rc801817411@nixpkgs.nixlore.dev>
In-Reply-To: <158626.rc801719745@nixpkgs.nixlore.dev>
References: <158626@nixpkgs.nixlore.dev> <158626.rc801719745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158626#discussion_r801817411
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/easyeffects/default.nix b/pkgs/applications/audio/easyeffects/default.nix
> @@ -49,15 +52,18 @@ stdenv.mkDerivation rec {
>      ninja
>      pkg-config
>      python3
> +    tbb

By default `nativeBuildInputs` are combined with `buildInputs` so the breakage will not be visible unless you are cross-compiling or add `strictDeps = true;` (that will separate them so it can be used as a quick check. Just know that it might also break some setup hooks so it should not be left in the code when you are using `wrapGAppsHook` & co. https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-hooks-gobject-introspection)
