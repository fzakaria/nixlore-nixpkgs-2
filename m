From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pango,harfbuzz: fix cross-OS builds
Date: Sat, 04 Feb 2023 10:14:26 +0000
Message-ID: <213998.rc1096513930@nixpkgs.nixlore.dev>
In-Reply-To: <213998.rc1093531211@nixpkgs.nixlore.dev>
References: <213998@nixpkgs.nixlore.dev> <213998.rc1093531211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213998#discussion_r1096513930
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/harfbuzz/default.nix b/pkgs/development/libraries/harfbuzz/default.nix
> @@ -10,6 +10,8 @@
>  , meson
>  , ninja
>  , gobject-introspection
> +, buildPackages
> +, withIntrospection ? stdenv.hostPlatform.emulatorAvailable buildPackages

I don't believe this function is documented at all, but this is how it's used in the few places it is.

Rather than documenting it though, I'd like to find a better interface.  I don't at all like how the implementation circumvents the lib/pkgs implementation by using a function that takes `pkgs` as its argument, so I think it should be moved into pkgs-lib or similar.  And there should be value that's always "can the host platform be emulated on the build platform?", because that's almost always what you want.  You shouldn't need to pass in package sets yourself for that.
