From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ell: 0.42 -> 0.43, iwd: 1.16 -> 1.17
Date: Wed, 01 Sep 2021 16:06:32 +0000
Message-ID: <136284.rc700359616@nixpkgs.nixlore.dev>
In-Reply-To: <136284.rc699247078@nixpkgs.nixlore.dev>
References: <136284@nixpkgs.nixlore.dev> <136284.rc699247078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136284#discussion_r700359616
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/iwd/default.nix b/pkgs/os-specific/linux/iwd/default.nix
> @@ -56,6 +57,14 @@ stdenv.mkDerivation rec {
>      "--with-systemd-networkdir=${placeholder "out"}/lib/systemd/network/"
>    ];
>  
> +  patches = [
> +    # Fix failure in test-eapol. Remove when bumping to 1.18
> +    (fetchpatch {
> +      url = "https://git.kernel.org/pub/scm/network/wireless/iwd.git/patch/?id=ed10b00afa3f4c087b46d7ba0b60a47bd05d8b39";
> +      sha256 = "0a6lz0wig5bsjvyx9f7r7amwi1ykapdqm1339ixa4356824mmjz8";

Ack, that makes sense. I fixed it up to use the other hash then (I'm guessing it wasn't a problem when building for me since I had prefetched the patch already at that point).
