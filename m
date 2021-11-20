From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: fix crash, enable debug symbols and clean up
Date: Sat, 20 Nov 2021 21:52:44 +0000
Message-ID: <146784.rc753718521@nixpkgs.nixlore.dev>
In-Reply-To: <146784.patch.8a2be27251d9@nixpkgs.nixlore.dev>
References: <146784@nixpkgs.nixlore.dev> <146784.patch.8a2be27251d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146784#discussion_r753718521
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -27,7 +27,9 @@
>  , ltoSupport ? (stdenv.isLinux && stdenv.is64bit), overrideCC, buildPackages
>  , gssSupport ? true, libkrb5
>  , pipewireSupport ? waylandSupport && webrtcSupport, pipewire
> -, jemallocSupport ? true, jemalloc
> +# FIXME: jemalloc cause crashes with LLVM 13.

Is `FIXME` the right marker for this comment?

If I understand correctly, the underlying problem would have to be fixed in `libwebp`. (See [bug report there](https://bugs.chromium.org/p/webp/issues/detail?id=545).)

As far as I understand common source code comment markers, `FIXME` marks locations where something has to be fixed _at or near the location of the comment_. This here should maybe instead be marked as a workaround. (As it works around a problem that ultimately should be fixed elsewhere.)
