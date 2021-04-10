From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: add patch to enable building with linux kernel 5.11
Date: Sat, 10 Apr 2021 15:26:23 +0000
Message-ID: <118740.rc611058013@nixpkgs.nixlore.dev>
In-Reply-To: <118740.rc609085059@nixpkgs.nixlore.dev>
References: <118740@nixpkgs.nixlore.dev> <118740.rc609085059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118740#discussion_r611058013
X-GitHub-Login: SuperSandro2000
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

You are sure the condition is correct? Right now the patch is applied if either is true, for example also when kernel 5.10 is used with 6.1.18.
