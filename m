From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lepton-eda: init at 1.9.13-20201211
Date: Thu, 05 Aug 2021 12:13:24 +0000
Message-ID: <109552.rc683395415@nixpkgs.nixlore.dev>
In-Reply-To: <109552.patch.b10ca781d771@nixpkgs.nixlore.dev>
References: <109552@nixpkgs.nixlore.dev> <109552.patch.b10ca781d771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109552#discussion_r683395415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtkextra/default.nix b/pkgs/development/libraries/gtkextra/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  src = fetchurl {
> +    url = "mirror://sourceforge/project/gtkextra/${lib.versions.majorMinor version}/${pname}-${version}.tar.gz";
> +    sha256 = "1mpihbyzhv3ymfim93l9xnxmzhwyqdba5xb4rdn5vggdg25766v5";
> +  };
> +
> +  preConfigure = ''
> +    sed -i -e 's;/usr/bin/file;${file}/bin/file;g' ./configure
> +  '';

```suggestion
  postPatch = ''
    substituteInPlace configure \
      --replace "/usr/bin/file" "${file}/bin/file"
  '';
```
