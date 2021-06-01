From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fakecam-cli: init at 0.0 (sic)
Date: Tue, 01 Jun 2021 20:47:58 +0000
Message-ID: <125128.rc643468188@nixpkgs.nixlore.dev>
In-Reply-To: <125128.patch.b69b9f942997@nixpkgs.nixlore.dev>
References: <125128@nixpkgs.nixlore.dev> <125128.patch.b69b9f942997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125128#discussion_r643468188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/fakecam-gui/default.nix b/pkgs/applications/video/fakecam-gui/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +      You need to add
> +      boot.extraModprobeConfig = "options v4l2loopback exclusive_caps=1 video_nr=2";
> +    '';
> +    license = licenses.mit;
> +    platform = platforms.linux;
> +    maintainer = with maintainers;[];
> +  };
> +}

```suggestion
{ buildGoModule, fetchFromGitHub, lib, wrapGAppsHook, gtk3, polkit, ffmpeg, pkg-config }:

buildGoModule rec {
  pname = "fakecam-gui";
  version = "0.0";

  src = fetchFromGitHub {
    owner = "UQuark0";
    repo = pname;
    rev = "v${version}";
    sha256 = "SY2/Lx2dFXgY+Nr1Pj8owz41HPVxSx3LmGE8Hi9eTsk=";
  };

  vendorSha256 = "stISOOuaXZGYKaTU7JBpVsk+EZjKFjvjik5Nr3q9nxw=";
  GOFLAGS = "-buildmode=pie -trimpath -ldflags=-s -w -linkmode=external -mod=readonly -modcacherw -v";

  nativeBuildInputs = [ wrapGAppsHook pkg-config ];
  buildInputs = [ gtk3 polkit ffmpeg ];

  meta = with lib;{
  	description = "...";
    longDescription = ''
      A fake webcam provider to stream custom video (CLI)
      You need to add
      boot.extraModprobeConfig = "options v4l2loopback exclusive_caps=1 video_nr=2";
    '';
    license = licenses.mit;
    platform = platforms.linux;
    maintainer = with maintainers; [ ];
  };
}
```

maintainer needs to be set and please add a short description.
