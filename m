From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update liquidsoap to 2.0.5
Date: Mon, 07 Feb 2022 10:44:32 +0000
Message-ID: <140777.rc800527338@nixpkgs.nixlore.dev>
In-Reply-To: <140777@nixpkgs.nixlore.dev>
References: <140777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140777#discussion_r800527338
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/gstreamer/default.nix b/pkgs/development/ocaml-modules/gstreamer/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    sha256 = "0y8xi1q0ld4hrk96bn6jfh9slyjrxmnlhm662ynacp3yzalp8jji";
> +  };
> +
> +  nativeBuildInputs = [ pkg-config ];
> +  buildInputs = [ dune-configurator ];
> +  propagatedBuildInputs = [ glib.dev gst_all_1.gstreamer.dev gst_all_1.gst-plugins-base ];
> +
> +  NIX_CFLAGS_COMPILE = [

```suggestion
  CFLAGS_COMPILE = [
```
Please only overwrite NIX_* variables if there is no other way because this overwrites and not appends.
