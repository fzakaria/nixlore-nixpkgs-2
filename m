From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Fri, 26 Nov 2021 13:39:41 +0000
Message-ID: <147486.rc757503960@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r757503960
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
> +  crystfel-general = { withGui, withXgandalf }: stdenv.mkDerivation rec {
> +    name = "crystfel";
> +    version = "0.10.0";
> +    src = fetchurl {
> +      url = "https://www.desy.de/~twhite/${name}/${name}-${version}.tar.gz";

```suggestion
    pname = "crystfel";
    version = "0.10.0";
    src = fetchurl {
      url = "https://www.desy.de/~twhite/${pname}/${pname}-${version}.tar.gz";
```
otherwise version is not amended to the final name.
