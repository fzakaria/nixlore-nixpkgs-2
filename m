From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxgtk32: init at 3.2.1
Date: Wed, 28 Sep 2022 22:38:52 +0000
Message-ID: <191729.rc982916611@nixpkgs.nixlore.dev>
In-Reply-To: <191729.patch.6ddbcccb6ee3@nixpkgs.nixlore.dev>
References: <191729@nixpkgs.nixlore.dev> <191729.patch.6ddbcccb6ee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191729#discussion_r982916611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wxwidgets/wxGTK32.nix b/pkgs/development/libraries/wxwidgets/wxGTK32.nix
> @@ -0,0 +1,173 @@
> [...]
> +        gst_all_1.gstreamer
> +        libpng
> +        libtiff
> +        libjpeg_turbo
> +        zlib
> +        pcre2
> +      ]
> +      ++ lib.optionals stdenv.isLinux [

```suggestion
    buildInputs = [
      gst_all_1.gst-plugins-base
      gst_all_1.gstreamer
      libpng
      libtiff
      libjpeg_turbo
      zlib
      pcre2
    ] ++ lib.optionals stdenv.isLinux [
```
