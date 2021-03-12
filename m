From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.hid-nintendo: init at 3.1
Date: Fri, 12 Mar 2021 10:27:08 +0000
Message-ID: <108348.rc593067311@nixpkgs.nixlore.dev>
In-Reply-To: <108348.patch.1c1e51ce318c@nixpkgs.nixlore.dev>
References: <108348@nixpkgs.nixlore.dev> <108348.patch.1c1e51ce318c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108348#discussion_r593067311
X-GitHub-Login: sugar700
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

```suggestion
    broken = lib.versionOlder kernel.version "4.14";
```

See https://github.com/NixOS/nixpkgs/issues/108938.
