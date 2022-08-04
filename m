From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobject-introspection: fix non-meson cross builds
Date: Thu, 04 Aug 2022 18:16:24 +0000
Message-ID: <185097.rc938113280@nixpkgs.nixlore.dev>
In-Reply-To: <185097.patch.267ef1f2dee1@nixpkgs.nixlore.dev>
References: <185097@nixpkgs.nixlore.dev> <185097.patch.267ef1f2dee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185097#discussion_r938113280
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/wrappers/g-ir-scanner-qemuwrapper.sh b/pkgs/development/libraries/gobject-introspection/wrappers/g-ir-scanner-qemuwrapper.sh
> @@ -0,0 +1,27 @@
> [...]
> +# in non-meson builds
> +
> +# see: https://github.com/void-linux/void-packages/blob/master/srcpkgs/gobject-introspection/files/g-ir-scanner-qemuwrapper
> +# https://github.com/openembedded/openembedded-core/blob/c5a14f39a6717a99b510cb97aa2fb403d4b98d99/meta/recipes-gnome/gobject-introspection/gobject-introspection_1.72.0.bb#L74
> +findfunc() {
> +    while read -r d; do \
> +        # some meson projects may have subprojects which use makefiles for docs(e.g. gi-docgen), ignore those as they will never be needed
> +        if [[ -f "$d/Makefile" && "$d" != *"subproject"* ]]; then

What's with the *subproject*? I don't understand why it's matching on that here...
