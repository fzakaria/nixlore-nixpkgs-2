From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinegrow: add version 7, keep version 6
Date: Sun, 18 Dec 2022 16:33:06 +0000
Message-ID: <206717.rc1051629864@nixpkgs.nixlore.dev>
In-Reply-To: <206717.rc1051629703@nixpkgs.nixlore.dev>
References: <206717@nixpkgs.nixlore.dev> <206717.rc1051629703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206717#discussion_r1051629864
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/pinegrow/default.nix b/pkgs/applications/editors/pinegrow/default.nix
> @@ -10,18 +10,31 @@
> [...]
> +    url = "https://download.pinegrow.com/PinegrowLinux64.${version6}.zip";
> +    sha256 = "sha256-gqRmu0VR8Aj57UwYYLKICd4FnYZMhM6pTTSGIY5MLMk=";
> +  };
> +
> +  pinegrow7src = fetchurl {
> +    url = "https://download.pinegrow.com/PinegrowLinux64.${version7}.zip";
> +    sha256 = "sha256-MdaJBmOPr1+J235IZPd3EBzbDTiORginyVKsjSkKbpE=";
> +  };

```suggestion
  versions = {
    6 = {
      versions = "6.8";
      src = fetchurl {
        url = "https://download.pinegrow.com/PinegrowLinux64.${version6}.zip";
        sha256 = "sha256-gqRmu0VR8Aj57UwYYLKICd4FnYZMhM6pTTSGIY5MLMk=";
      };
    };
    7 = {
      version = "7.03"
      src = fetchurl {
        url = "https://download.pinegrow.com/PinegrowLinux64.${version7}.zip";
        sha256 = "sha256-MdaJBmOPr1+J235IZPd3EBzbDTiORginyVKsjSkKbpE=";
      };
    };
  };
```
