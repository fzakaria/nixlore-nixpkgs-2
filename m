From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linuxPackages.gvusb2: init at 2020-07-27-unstable
Date: Sun, 17 Jan 2021 08:37:04 +0000
Message-ID: <109560.rc559097739@nixpkgs.nixlore.dev>
In-Reply-To: <109560.patch.e9cacce0a3f1@nixpkgs.nixlore.dev>
References: <109560@nixpkgs.nixlore.dev> <109560.patch.e9cacce0a3f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109560#discussion_r559097739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/gvusb2/default.nix b/pkgs/os-specific/linux/gvusb2/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  patches = with lib; [
> +    ./Makefile.patch
> +  ] ++ (optional (versionOlder kernel.version "5.7") ./vfl_type_grabber.patch);
> +
> +  installPhase = ''
> +    install -D {,$out/${kerneldir}/extra/}gvusb2-sound.ko
> +    install -D {,$out/${kerneldir}/extra/}gvusb2-video.ko

```suggestion
    install -D gvusb2-sound.ko $out/${kerneldir}/extra/gvusb2-sound.ko
    install -D gvusb2-video.ko $out/${kerneldir}/extra/gvusb2-video.ko
```
