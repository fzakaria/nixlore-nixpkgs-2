From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soundconverter: init at 4.0.3
Date: Thu, 30 Dec 2021 19:37:46 +0000
Message-ID: <152733.rc776846504@nixpkgs.nixlore.dev>
In-Reply-To: <152733.rc776838035@nixpkgs.nixlore.dev>
References: <152733@nixpkgs.nixlore.dev> <152733.rc776838035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152733#discussion_r776846504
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

I managed to get a bit forward with tests using this:
```nix
{
  preCheck = let
    gst = pkgs.gsettings-desktop-schemas;
  in ''
    addToSearchPath XDG_DATA_DIRS "${gst}/share/gsettings-schemas/${gst.name}"
    addToSearchPath XDG_DATA_DIRS "$out/share/gsettings-schemas/${pname}-${version}"
  '';
}
```
But now I'm getting these:
```
ERROR: Disabling flac-enc output. Do you have "gst-plugins-good" installed?
ERROR: Disabling wav-enc output. Do you have "gst-plugins-good" installed?
ERROR: Disabling vorbis-enc output. Do you have "gst-plugins-base" installed?
ERROR: Disabling vorbis-mux output. Do you have "gst-plugins-base" installed?
ERROR: Disabling mp3-id-tags output. Do you have "gst-plugins-good" installed?
ERROR: Disabling mp3-vbr-tags output. Do you have "gst-plugins-ugly" installed?
ERROR: Disabling mp3-enc output. Do you have "gst-plugins-good" installed?
ERROR: Disabling aac-mux output. Do you have "gst-plugins-good" installed?
ERROR: Disabling opus-enc output. Do you have "gst-plugins-base" installed?
ERROR: Disabling aac-enc output. Do you have "gst-plugins-bad" installed?
```
Tests seem to be harder to get to work then the app itself.
