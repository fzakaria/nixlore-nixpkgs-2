From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.tophat: patch missing dependency
Date: Fri, 25 Nov 2022 00:18:13 +0000
Message-ID: <201318.rc1031920533@nixpkgs.nixlore.dev>
In-Reply-To: <201318.rc1022825780@nixpkgs.nixlore.dev>
References: <201318@nixpkgs.nixlore.dev> <201318.rc1022825780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201318#discussion_r1031920533
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch b/pkgs/desktops/gnome/extensions/extensionOverridesPatches/tophat_at_fflewddur.github.io.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/extension.js
> ++++ b/extension.js
> +@@ -32,7 +32,7 @@ let Mem = null;
> + let Net = null;
> + try {
> +     // eslint-disable-next-line no-unused-vars
> +-    GTop = imports.gi.GTop;
> ++    GTop = imports.gi.GIRepository.Repository.prepend_search_path('@gtop_path@');

Thank you for the input, I've updated it.

---

@not-my-segfault please take a look.
