From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynx: add patch for CVE-2021-38165
Date: Sat, 07 Aug 2021 22:30:20 +0000
Message-ID: <133057.rc684684785@nixpkgs.nixlore.dev>
In-Reply-To: <133057.rc684684642@nixpkgs.nixlore.dev>
References: <133057@nixpkgs.nixlore.dev> <133057.rc684684642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133057#discussion_r684684785
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/lynx/default.nix b/pkgs/applications/networking/browsers/lynx/default.nix
> @@ -22,6 +23,14 @@ stdenv.mkDerivation rec {
>  
>    hardeningEnable = [ "pie" ];
>  
> +  patches = [
> +    # To fix the build with wlroots 0.14.0:
> +    (fetchpatch {
> +      url = "https://git.alpinelinux.org/aports/plain/main/lynx/CVE-2021-38165.patch";

That's why I wanted to vendor it initially, since I saw most other packages just commit the patch to Nixpkgs also. How come fetchpatch is preferred in Nixpkgs? I've added you as a Co-author by the way, thanks for the feedback.
