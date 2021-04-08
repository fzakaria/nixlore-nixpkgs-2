From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: add patch to enable building with linux kernel 5.11
Date: Thu, 08 Apr 2021 23:48:00 +0000
Message-ID: <118740.rc610208850@nixpkgs.nixlore.dev>
In-Reply-To: <118740.rc609085059@nixpkgs.nixlore.dev>
References: <118740@nixpkgs.nixlore.dev> <118740.rc609085059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118740#discussion_r610208850
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/virtualbox/default.nix b/pkgs/os-specific/linux/virtualbox/default.nix
> @@ -14,6 +14,12 @@ stdenv.mkDerivation {
>    makeFlags = [ "INSTALL_MOD_PATH=$(out)" ];
>    installTargets = [ "install" ];
>  
> +  # VirtualBox 6.1.18 doesn't build with linux kernel 5.11.  This fix is based on
> +  # the discussion at https://forums.virtualbox.org/viewtopic.php?f=7&t=101860
> +  patches = lib.optionals (lib.versionAtLeast kernel.version "5.11" || lib.versionAtLeast "6.1.18" virtualbox.version) [

@SuperSandro2000 I think it ought to work with other kernels, but I'm not sure.

My expectation is that this will almost certainly be fixed in a near-future release of VirtualBox, so we could remove it then.
