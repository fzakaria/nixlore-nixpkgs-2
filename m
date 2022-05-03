From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Tue, 03 May 2022 16:42:13 +0000
Message-ID: <171274.rc863970870@nixpkgs.nixlore.dev>
In-Reply-To: <171274.rc863675811@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev> <171274.rc863675811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#discussion_r863970870
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
> @@ -1,26 +1,62 @@
> [...]
>  
> +  GMMPROC_DIR = "${glibmm}/lib/glibmm-2.4/proc";
> +  PERL = (perl.withPackages (p: [ p.XMLParser ])) + "/bin/perl";
> +
> +  # must run before autoreconfPhase
> +  postPatch = ''
> +    autoupdate
> +    sed -i '/^autoreconf /d' autogen.sh

> ```
>     Install Prefix:              /usr/local
> ```

my bad, i had autoconf.sh in configurePhase
