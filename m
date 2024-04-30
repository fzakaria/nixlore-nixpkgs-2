From: "philg-dev" <philg-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcloud crashes with SIGSEGV on recent nixpkgs unstable
Date: Tue, 30 Apr 2024 16:24:26 +0000
Message-ID: <226339.c2085865394@nixpkgs.nixlore.dev>
In-Reply-To: <226339@nixpkgs.nixlore.dev>
References: <226339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226339#issuecomment-2085865394
X-GitHub-Login: philg-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @StefanSchroeder a basic NixOS module could look something like this: https://gist.github.com/R-VdP/999dd803c96aee0cb6a176eadef0978e
> 
> I included the part that updates pcloud to the latest 1.13.0 release.

Thanks a lot for providing this workaround.

Just in case anybody else still needs to use this workaround...
I've updated the pCloud version used by this workaround to the current `1.14.5` from the pCloud website as follows:

```
      version = "1.14.5";
      code = "XZ0AMJ0ZdrENNeVMNI4Tz3lO1nxr577ryOMV";
      # Archive link's codes: https://www.pcloud.com/release-notes/linux.html
      src = pkgs.fetchzip {
        url = "https://api.pcloud.com/getpubzip?code=${code}&filename=${prev.pname}-${version}.zip";
        hash = "sha256-a577iWPrke3EizG03m0+hjSoPzA4wDai/QMX2Zl7MF0=";
      };
```
