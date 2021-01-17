From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linuxPackages.gvusb2: init at 2020-07-27-unstable
Date: Sun, 17 Jan 2021 08:36:36 +0000
Message-ID: <109560.rc559097680@nixpkgs.nixlore.dev>
In-Reply-To: <109560.patch.e9cacce0a3f1@nixpkgs.nixlore.dev>
References: <109560@nixpkgs.nixlore.dev> <109560.patch.e9cacce0a3f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109560#discussion_r559097680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/gvusb2/default.nix b/pkgs/os-specific/linux/gvusb2/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    install -D {,$out/${kerneldir}/extra/}gvusb2-sound.ko
> +    install -D {,$out/${kerneldir}/extra/}gvusb2-video.ko
> +  '';
> +
> +  meta = with lib; {
> +    description = "A linux driver for the IO-DATA GV-USB2 SD capture device";
> +    homepage = "https://github.com/Isaac-Lozano/GV-USB2-Driver";
> +    license = licenses.gpl2;

```suggestion
    license = with licenses [ bsd3 gpl2Only ];
```
