From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fragments: init at 1.5
Date: Mon, 16 Aug 2021 08:00:58 +0000
Message-ID: <134007.rc689318104@nixpkgs.nixlore.dev>
In-Reply-To: <134007.rc689069867@nixpkgs.nixlore.dev>
References: <134007@nixpkgs.nixlore.dev> <134007.rc689069867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134007#discussion_r689318104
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

What did you try? The patch now says `find_library('libcurl')` instead of `find_library('curl')`. Similarly, it should be `find_library('z')`.
