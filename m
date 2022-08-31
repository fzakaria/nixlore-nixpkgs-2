From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kleopatra: fix broken build
Date: Wed, 31 Aug 2022 05:04:54 +0000
Message-ID: <188974.rc959163645@nixpkgs.nixlore.dev>
In-Reply-To: <188974.rc959048823@nixpkgs.nixlore.dev>
References: <188974@nixpkgs.nixlore.dev> <188974.rc959048823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188974#discussion_r959163645
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kleopatra.nix b/pkgs/applications/kde/kleopatra.nix
> @@ -1,21 +1,31 @@
> [...]
>    knotifications, kwindowsystem, kxmlgui, libkleo, kcrash
>  }:
>  
>  mkDerivation {
>    pname = "kleopatra";
> +
> +  patches = [
> +    (fetchpatch {

I totally forgot. The reason is that the released version is not compatible with the version of pgpme we (and arch) have.
