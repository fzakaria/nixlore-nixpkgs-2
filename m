From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uudeview: don't hardeningDisable format
Date: Thu, 26 Nov 2020 09:12:56 +0000
Message-ID: <99403.rc530877013@nixpkgs.nixlore.dev>
In-Reply-To: <99403.rc530680692@nixpkgs.nixlore.dev>
References: <99403@nixpkgs.nixlore.dev> <99403.rc530680692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99403#discussion_r530877013
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uudeview/default.nix b/pkgs/tools/misc/uudeview/default.nix
> @@ -1,18 +1,35 @@
> [...]
> +
>    configureFlags = [ "--enable-tk=${tk.dev}" "--enable-tcl=${tcl}" ];
>  
> -  # https://wiki.tcl.tk/3577
> -  patches = [ ./matherr.patch ];
> +  patches = [
> +    # https://wiki.tcl.tk/3577
> +    ./matherr.patch

that patch was introduced in 14fc982e0c03e3ef220a95a0f724b02d4c916a8f by @Infinisil and I do not touch it. I only modify the patch header to be compatible to patchFlags = [ "-p0" ] which I must set for the newly added patch
