From: "roedals" <roedals@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.hid-nintendo: init at 3.1
Date: Mon, 05 Apr 2021 07:09:59 +0000
Message-ID: <108348.rc606953790@nixpkgs.nixlore.dev>
In-Reply-To: <108348.rc593067311@nixpkgs.nixlore.dev>
References: <108348@nixpkgs.nixlore.dev> <108348.rc593067311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108348#discussion_r606953790
X-GitHub-Login: roedals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-nintendo/default.nix b/pkgs/os-specific/linux/hid-nintendo/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "A Nintendo HID kernel module";
> +    homepage = "https://github.com/nicman23/dkms-hid-nintendo";
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.rencire ];
> +    platforms = platforms.linux;
> +    broken = stdenv.lib.versionOlder kernel.version "4.14";

This would work too:
```suggestion
    broken = versionOlder kernel.version "4.14";
```
