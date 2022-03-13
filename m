From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gdk-pixbuf: multiple module files
Date: Sun, 13 Mar 2022 18:05:10 +0000
Message-ID: <153275.rc825484028@nixpkgs.nixlore.dev>
In-Reply-To: <153275.patch.fd073f94cf97@nixpkgs.nixlore.dev>
References: <153275@nixpkgs.nixlore.dev> <153275.patch.fd073f94cf97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153275#discussion_r825484028
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh b/pkgs/build-support/setup-hooks/wrap-gapps-hook/wrap-gapps-hook.sh
> @@ -11,7 +11,7 @@ addEnvHooks "${targetOffset:?}" find_gio_modules
>  
>  gappsWrapperArgsHook() {
>      if [ -n "$GDK_PIXBUF_MODULE_FILE" ]; then
> -        gappsWrapperArgs+=(--set GDK_PIXBUF_MODULE_FILE "$GDK_PIXBUF_MODULE_FILE")
> +        gappsWrapperArgs+=(--suffix GDK_PIXBUF_MODULE_FILE : "$GDK_PIXBUF_MODULE_FILE")

I wonder if `--prefix` might be safer here. E.g. in case user has `GDK_PIXBUF_MODULE_FILE` in their environment containing ABI incompatible loaders (assuming the cache format is stable, first registered module for given file takes precedence, and modules are loaded lazily). But it is not clear to me what handles matching the image to a module, so :woman_shrugging:
