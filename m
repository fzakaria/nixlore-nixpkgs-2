From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxefmsynth: init at 1.3.5
Date: Wed, 31 Mar 2021 17:32:51 +0000
Message-ID: <108859.rc605090869@nixpkgs.nixlore.dev>
In-Reply-To: <108859.patch.b052255e34da@nixpkgs.nixlore.dev>
References: <108859@nixpkgs.nixlore.dev> <108859.patch.b052255e34da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108859#discussion_r605090869
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/oxefmsynth/default.nix b/pkgs/applications/audio/oxefmsynth/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    name = "vstsdk3610_11_06_2018_build_37";
> +    src = fetchurl {
> +      url =
> +        "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/${name}.zip";
> +      sha256 = "176lr4gadgdnvv56q19amf533g5wbgvq4s28fi0zldjnjl1iwp9y";
> +    };
> +    nativeBuildInputs = [ unzip ];
> +    installPhase = "cp -r . $out";

```suggestion
    name = "vstsdk3610_11_06_2018_build_37";
    src = fetchzip {
      url = "https://web.archive.org/web/20181016150224if_/https://download.steinberg.net/sdk_downloads/${name}.zip";
      sha256 = "176lr4gadgdnvv56q19amf533g5wbgvq4s28fi0zldjnjl1iwp9y";
    };
```
