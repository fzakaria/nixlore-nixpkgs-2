From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Tue, 03 May 2022 11:53:42 +0000
Message-ID: <171274.rc863697205@nixpkgs.nixlore.dev>
In-Reply-To: <171274.patch.c9cb28e97cfe@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev> <171274.patch.c9cb28e97cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#discussion_r863697205
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
> @@ -1,26 +1,62 @@
> [...]
> +    gst_all_1.gst-plugins-base
> +    gst_all_1.gst-plugins-good
> +  ];
>  
>    enableParallelBuilding = true;
>  
> +  GMMPROC_DIR = "${glibmm}/lib/glibmm-2.4/proc";
> +  PERL = (perl.withPackages (p: [ p.XMLParser ])) + "/bin/perl";

`GMMPROC_DIR` is already picked up from pkg-config. And there is no need to pollute the environment with more variables.

```suggestion
  makeFlags = [
    # For gmmproc
    "PERL=${(perl.withPackages (p: [ p.XMLParser ])).interpreter}"
  ];
```
