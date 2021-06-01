From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk8: Remove default java.library.path
Date: Tue, 01 Jun 2021 18:56:38 +0000
Message-ID: <123708.rc643403021@nixpkgs.nixlore.dev>
In-Reply-To: <123708.patch.649f8b67ac73@nixpkgs.nixlore.dev>
References: <123708@nixpkgs.nixlore.dev> <123708.patch.649f8b67ac73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123708#discussion_r643403021
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/openjdk/fix-library-path-jdk8.patch b/pkgs/development/compilers/openjdk/fix-library-path-jdk8.patch
> @@ -0,0 +1,37 @@
> [...]
> + #define ENDORSED_DIR    "/lib/endorsed"
> + 
> +@@ -437,13 +437,13 @@ void os::init_system_properties_values() {
> +                                                      strlen(v) + 1 +
> +                                                      sizeof(SYS_EXT_DIR) + sizeof("/lib/") + strlen(cpu_arch) + sizeof(DEFAULT_LIBPATH) + 1,
> +                                                      mtInternal);
> +-    sprintf(ld_library_path, "%s%s" SYS_EXT_DIR "/lib/%s:" DEFAULT_LIBPATH, v, v_colon, cpu_arch);
> ++    sprintf(ld_library_path, "%s%s", v);

This looks spooky to me, shouldn't the format string be "%s" after this change?
