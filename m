From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fragments: init at 1.5
Date: Sun, 15 Aug 2021 10:48:37 +0000
Message-ID: <134007.rc689069867@nixpkgs.nixlore.dev>
In-Reply-To: <134007@nixpkgs.nixlore.dev>
References: <134007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134007#discussion_r689069867
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/apps/fragments/dependency-resolution.patch b/pkgs/desktops/gnome/apps/fragments/dependency-resolution.patch
> @@ -0,0 +1,25 @@
> [...]
> ++++ b/meson.build
> +@@ -32,10 +32,11 @@ transmission_dep = declare_dependency(
> + 				meson.get_compiler('c').find_library('dht'),
> + 				meson.get_compiler('c').find_library('natpmp'),
> + 				meson.get_compiler('c').find_library('event'),
> +-				meson.get_compiler('c').find_library('libcurl'),
> +-				meson.get_compiler('c').find_library('libcrypto'),
> ++				meson.get_compiler('c').find_library('libcurl', dirs: '@curl@/lib'),

`find_library` should be passed library name without `lib` prefix. Then it will be found automatically.
