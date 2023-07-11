From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Tue, 11 Jul 2023 09:00:29 +0000
Message-ID: <242681.rc1259436028@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1259281657@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1259281657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1259436028
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +
> +  # Crystal compiler has a strange issue with OpenSSL. The project will not compile due to
> +  # main_module:(.text+0x6f0): undefined reference to `SSL_library_init'
> +  # There is an explanation for this https://danilafe.com/blog/crystal_nix_revisited/
> +  # Shortly, adding pkg-config to buildInputs along with openssl fixes the issue.
> +
> +  nativeBuildInputs = [ gtk3 glib gobject-introspection wrapGAppsHook4 ];
> +  buildInputs = [ libadwaita gtk4 openssl libxml2 pkg-config ];

Again, using `pkg-config` in `buildInputs` is usually wrong, and using it in `nativeBuildInputs` still builds successfully for me, while feeling semantically more correct for potential cross builds.

I sadly can not check your vs my variant in a cross build, as there is LLVM in the dependency graph which needs to be built from scratch for the cross build, which will take a couple of hours on my machine.

Though I will definitely report back once I have more to compare.
