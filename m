From: "ony" <ony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pidgin: 2.13.0 -> 2.14.6
Date: Sun, 11 Jul 2021 22:52:14 +0000
Message-ID: <129962.rc667546515@nixpkgs.nixlore.dev>
In-Reply-To: <129962.rc667538937@nixpkgs.nixlore.dev>
References: <129962@nixpkgs.nixlore.dev> <129962.rc667538937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129962#discussion_r667546515
X-GitHub-Login: ony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgnt/default.nix b/pkgs/development/libraries/libgnt/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, gtk-doc, docbook-xsl-nons
> +, glib, ncurses, libxml2
> +}:
> +let
> +  # Pidgin will get build-time dependency on gtk-doc anyway (through gstreamer).
> +  docs = true;
> +in
> +stdenv.mkDerivation rec {

Re-named `docs` to `buildDocs` using `rnix-lsp` :slightly_smiling_face:  and moved to argument as `buildDocs ? true`.

I also removed comment about `gstreamer` which is not part of dependencies for `libgnt` and `gtk-doc` is not pulled indirectly in absence of `gtk-doc` in build inputs.
