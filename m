From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] libreoffice: add update script and 7.2.5 -> 7.3.3
Date: Wed, 25 May 2022 18:58:22 +0000
Message-ID: <174578.rc882016417@nixpkgs.nixlore.dev>
In-Reply-To: <174578.patch.8315cf274bf0@nixpkgs.nixlore.dev>
References: <174578@nixpkgs.nixlore.dev> <174578.patch.8315cf274bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174578#discussion_r882016417
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/libreoffice/darwin/darwin.nix b/pkgs/applications/office/libreoffice/darwin/darwin.nix
> @@ -0,0 +1,84 @@
> [...]
> +    };
> +
> +    x86_64-darwin = rec {
> +      arch = "x86_64";
> +      archSuffix = "x86-64";
> +      url = "${baseUrl}/${version}/mac/${arch}/LibreOffice_${version}_MacOS_${archSuffix}.dmg";
> +      sha256 = "fb2f9bb90eee34a22af3a2bf2854ef5b76098302b3c41d13d4f543f0d72b994f";
> +    };

```suggestion
  appName = "LibreOffice.app";
  scriptName = "soffice";
  version = "7.3.3";
  dist = {
    aarch64-darwin = rec {
      arch = "aarch64";
      archSuffix = arch;
      url = "https://download.documentfoundation.org/libreoffice/stable/${version}/mac/${arch}/LibreOffice_${version}_MacOS_${archSuffix}.dmg";
      sha256 = "50ed3deb8d9c987516e2687ebb865bca15486c69da79f1b6d74381e43f2ec863";
    };

    x86_64-darwin = rec {
      arch = "x86_64";
      archSuffix = "x86-64";
      url = "https://download.documentfoundation.org/libreoffice/stable/${version}/mac/${arch}/LibreOffice_${version}_MacOS_${archSuffix}.dmg";
      sha256 = "fb2f9bb90eee34a22af3a2bf2854ef5b76098302b3c41d13d4f543f0d72b994f";
    };
```

I don't even know from where arch and archSuffix are coming. This is not easily debuggable when the URL changes.
