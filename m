From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video-trimmer: init at 0.7.1
Date: Wed, 31 Aug 2022 17:01:20 +0000
Message-ID: <187730.rc959822189@nixpkgs.nixlore.dev>
In-Reply-To: <187730.patch.6b45d2a1d2c6@nixpkgs.nixlore.dev>
References: <187730@nixpkgs.nixlore.dev> <187730.patch.6b45d2a1d2c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187730#discussion_r959822189
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/video-trimmer/default.nix b/pkgs/applications/video/video-trimmer/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +    hash = "sha256-cB5dVrEbISvHrOb87uVZSkT694VKtPtyk+c1tYNCTp0=";
> +  };
> +
> +  patches = [
> +    # The metainfo.xml file has a URL to a screenshot of the application,
> +    # unaccessible in the build's sandbox. We don't need the screenshot, so
> +    # it's best to remove it.
> +    ./remove-screenshot-metainfo.diff

The proper solution is passing `--nonet` argument to `appstream-util`. Or you can just not add `appstream-glib` since it is not required:

https://gitlab.gnome.org/YaLTeR/video-trimmer/-/blob/b2bdcdc8eb2112e38059dad2abdae2b32015b17e/data/meson.build#L38-43
