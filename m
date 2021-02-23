From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.hid-nintendo: init at 3.1
Date: Tue, 23 Feb 2021 19:56:31 +0000
Message-ID: <108348.rc581345696@nixpkgs.nixlore.dev>
In-Reply-To: <108348.patch.1c1e51ce318c@nixpkgs.nixlore.dev>
References: <108348@nixpkgs.nixlore.dev> <108348.patch.1c1e51ce318c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108348#discussion_r581345696
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hid-nintendo/default.nix b/pkgs/os-specific/linux/hid-nintendo/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description = "A Nintendo HID kernel module";
> +    homepage = "https://github.com/nicman23/dkms-hid-nintendo";
> +    license = licenses.gpl2;
> +    maintainers = [ maintainers.rencire ];
> +    platforms = platforms.linux;
> +    broken = builtins.elem kernel.version ["libre" "4.4" "4.9"];

```suggestion
    broken = stdenv.lib.versionOlder kernel.version "4.14";
```

Instead of restricting specific versions, you may want to use `versionOlder`. linux-libre likely failed due to linux-libre being broken rather than due to an issue with the package, so it shouldn't be explicitly blocked.
