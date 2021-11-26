From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Fri, 26 Nov 2021 13:34:35 +0000
Message-ID: <147486.rc757500830@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r757500830
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +    buildInputs = [ eigen ];
> +  };
> +
> +  pinkIndexer = stdenv.mkDerivation rec {
> +    name = "pinkindexer";
> +    version = "8a828788f8272a89d484b00afbd2500c2c1ff974";
> +    src = fetchurl {
> +      url = "https://gitlab.desy.de/thomas.white/${name}/-/archive/${version}/${name}-${version}.tar.gz";

```suggestion
    pname = "pinkindexer";
    version = "8a828788f8272a89d484b00afbd2500c2c1ff974";
    src = fetchurl {
      url = "https://gitlab.desy.de/thomas.white/${pname}/-/archive/${version}/${pname}-${version}.tar.gz";
```
