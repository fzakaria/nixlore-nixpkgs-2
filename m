From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: patch to fix xkb layout crash
Date: Thu, 20 Apr 2023 09:47:06 +0000
Message-ID: <227077.rc1172349525@nixpkgs.nixlore.dev>
In-Reply-To: <227077.rc1172345174@nixpkgs.nixlore.dev>
References: <227077@nixpkgs.nixlore.dev> <227077.rc1172345174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227077#discussion_r1172349525
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-6/patches/qtwebengine-xkb-includes.patch b/pkgs/development/libraries/qt-6/patches/qtwebengine-xkb-includes.patch
> @@ -0,0 +1,12 @@
> [...]
> ++++ b/src/3rdparty/chromium/ui/events/ozone/layout/xkb/xkb_keyboard_layout_engine.cc	2023-04-19 22:01:35.860196284 +0900
> +@@ -637,8 +637,7 @@
> +                           .variant = layout_variant.c_str(),
> +                           .options = ""};
> +   std::unique_ptr<xkb_context, XkbContextDeleter> context;
> +-  context.reset(xkb_context_new(XKB_CONTEXT_NO_DEFAULT_INCLUDES));
> +-  xkb_context_include_path_append(context.get(), "/usr/share/X11/xkb");
> ++  context.reset(xkb_context_new(XKB_CONTEXT_NO_FLAGS));

My reading is that setting `XKB_CONTEXT_NO_DEFAULT_INCLUDES` (as it did before this patch) means it ignores `XKB_CONFIG_ROOT` (what NixOS sets).

After the patch, we only set `XKB_CONTEXT_NO_FLAGS`, which I believe means we get the default includes.

> And would these also apply to chromium

Nope, as @apfelkuchen6 pointed out (https://github.com/NixOS/nixpkgs/issues/226484#issuecomment-1510498373), this is in `#if defined(TOOLKIT_QT)`, so chromium doesn't build this code.
