From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: fix broken svg icons
Date: Sun, 11 Oct 2020 16:56:07 +0000
Message-ID: <100254.rc502939797@nixpkgs.nixlore.dev>
In-Reply-To: <100254.rc502937959@nixpkgs.nixlore.dev>
References: <100254@nixpkgs.nixlore.dev> <100254.rc502937959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100254#discussion_r502939797
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/sc-controller/default.nix b/pkgs/misc/drivers/sc-controller/default.nix
> @@ -34,6 +35,7 @@ buildPythonApplication rec {
>  
>    preFixup = ''
>      gappsWrapperArgs+=(--prefix LD_LIBRARY_PATH : "$LD_LIBRARY_PATH")
> +    gappsWrapperArgs+=(--set GDK_PIXBUF_MODULE_FILE ${librsvg}/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache)

I found this commit 6c5983a291530f040deb97881e80cca373a5b29e to be the cause while bisecting, maybe it means something to you.
