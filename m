From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Thu, 30 Dec 2021 19:59:57 +0000
Message-ID: <152733.rc776851814@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc776838035@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc776838035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r776851814
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/soundconverter/default.nix b/pkgs/applications/audio/soundconverter/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://launchpad.net/soundconverter/trunk/${version}/+download/${pname}-${version}.tar.gz";
> +    sha256 = "sha256-hzIG/4LD3705erPYvXb7uoRwF9LtKKIKB3jrhpYMsZ0=";
> +  };
> +
> +  # FIXME: Tests still fail with:
> +  # 'No GSettings schemas are installed on the system'

I managed to fix some errors with this:
```nix
{
  preCheck = let
    gst = pkgs.gsettings-desktop-schemas;
  in ''
    addToSearchPath XDG_DATA_DIRS "${gst}/share/gsettings-schemas/${gst.name}"
    addToSearchPath XDG_DATA_DIRS "$out/share/gsettings-schemas/${pname}-${version}"
    addToSearchPath PYTHONPATH "$PWD/tests"
    export HOME=$(mktemp -d)
  '';
}
```
But I'm still getting this all over the place:
```
WARNING: fdkaacenc is recommended for aac conversion but it is not available. It can be installed with gst-plugins-bad. Using avenc_aac instead.
ERROR: gstreamer error when creating pipeline: gst_parse_error: no element "avenc_aac" (1): /build/soundconverter-4.0.3/tests/test data/audio/b/c.mp3
```
So it's not seeing gstreamer plugins when running tests.
