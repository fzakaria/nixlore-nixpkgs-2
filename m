From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/htop: add module
Date: Tue, 21 Sep 2021 19:26:17 +0000
Message-ID: <138811.rc713353265@nixpkgs.nixlore.dev>
In-Reply-To: <138811.rc713334846@nixpkgs.nixlore.dev>
References: <138811@nixpkgs.nixlore.dev> <138811.rc713334846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138811#discussion_r713353265
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
> @@ -32,6 +32,11 @@ stdenv.mkDerivation rec {
>      ++ optional sensorsSupport "--with-sensors"
>    ;
>  
> +  postInstall = ''
> +    # link $prefix/etc to /etc (sysconfdir is $prefix/etc) to fix reading global htoprc
> +    ln -s /etc $out/etc
> +  '';

That should be referenced in code somewhere and we can hijack the path there.
