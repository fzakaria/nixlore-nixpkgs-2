From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fakecam-cli: init at 0.0 (sic)
Date: Tue, 01 Jun 2021 20:48:56 +0000
Message-ID: <125128.rc643468786@nixpkgs.nixlore.dev>
In-Reply-To: <125128.patch.33a50eb1f353@nixpkgs.nixlore.dev>
References: <125128@nixpkgs.nixlore.dev> <125128.patch.33a50eb1f353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125128#discussion_r643468786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/fakecam-cli/default.nix b/pkgs/applications/video/fakecam-cli/default.nix
> @@ -0,0 +1,24 @@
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
{ buildGoModule, fetchFromGitHub, lib }:

buildGoModule rec {
  pname = "fakecam-cli";
  version = "0.0";

  src = fetchFromGitHub {
    owner = "UQuark0";
    repo = pname;
    rev = "v${version}";
    sha256 = "pBsjjomQEoqL8tXgh981A/fnlu/TYW/LrDBSzbxAm5Q=";
  };

  vendorSha256 = "ZQqvEsd2sRaAFo1lGVMJZ49CjQj4HLeLPbDCLY8yj8o=";

  GOFLAGS = "-buildmode=pie -trimpath -ldflags=-linkmode=external -mod=readonly -modcacherw -v";

  meta = with lib; {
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
