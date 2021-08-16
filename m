From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fragments: init at 1.5
Date: Mon, 16 Aug 2021 02:01:28 +0000
Message-ID: <134007.rc689196440@nixpkgs.nixlore.dev>
In-Reply-To: <134007.rc689069867@nixpkgs.nixlore.dev>
References: <134007@nixpkgs.nixlore.dev> <134007.rc689069867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134007#discussion_r689196440
X-GitHub-Login: emilytrau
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

This worked for curl, but it still doesn't detect openssl and zlib. Would you have any advice?
