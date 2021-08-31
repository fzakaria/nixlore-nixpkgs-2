From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ell: 0.42 -> 0.43, iwd: 1.16 -> 1.17
Date: Tue, 31 Aug 2021 11:51:45 +0000
Message-ID: <136284.rc699247078@nixpkgs.nixlore.dev>
In-Reply-To: <136284.patch.306f04e43dde@nixpkgs.nixlore.dev>
References: <136284@nixpkgs.nixlore.dev> <136284.patch.306f04e43dde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136284#discussion_r699247078
X-GitHub-Login: bobby285271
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

Do you have any ideas with the hash mismatch? This is what I got:

```suggestion
      sha256 = "0n8ixrbfh428ajncakcb9kd2n4fw82kw9sfskn1d9ny0lrg39nvg";
```
