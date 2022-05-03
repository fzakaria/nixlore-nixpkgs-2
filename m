From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gstreamermm: 1.10.0 -> unstable-2022-05-03
Date: Tue, 03 May 2022 11:19:09 +0000
Message-ID: <171274.rc863676860@nixpkgs.nixlore.dev>
In-Reply-To: <171274.patch.c9cb28e97cfe@nixpkgs.nixlore.dev>
References: <171274@nixpkgs.nixlore.dev> <171274.patch.c9cb28e97cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171274#discussion_r863676860
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/gstreamermm/default.nix b/pkgs/development/libraries/gstreamer/gstreamermm/default.nix
> @@ -1,26 +1,62 @@
> [...]
> +  # must run before autoreconfPhase
> +  postPatch = ''
> +    autoupdate
> +    sed -i '/^autoreconf /d' autogen.sh
> +    NOCONFIGURE=1 ./autogen.sh
> +  '';
> +
> +  configureFlags = [ "--enable-maintainer-mode" ]; # from autogen.sh

Maybe something like:

```suggestion
  configureFlags = [
    # Enable generating of binding code (pre-generated C++ files not available in Git).
    "--enable-maintainer-mode"
  ];
```
