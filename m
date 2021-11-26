From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CrystFEL: init at 0.10.1
Date: Fri, 26 Nov 2021 13:35:54 +0000
Message-ID: <147486.rc757501615@nixpkgs.nixlore.dev>
In-Reply-To: <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
References: <147486@nixpkgs.nixlore.dev> <147486.patch.93332c27798a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147486#discussion_r757501615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/crystfel/default.nix b/pkgs/applications/science/physics/crystfel/default.nix
> @@ -0,0 +1,133 @@
> [...]
> +  # to be herculean task.
> +  mosflm = stdenv.mkDerivation rec {
> +    name = "mosflm";
> +    version = "7.4.0";
> +
> +    src = fetchurl {
> +      # It's version 7.4.0 but the version string in the URL is "ver740", hence replaceStrings
> +      url = "https://www.mrc-lmb.cam.ac.uk/${name}/${name}/ver${builtins.replaceStrings ["."] [""] version}/pre-built/${name}-linux-64-noX11.zip";

```suggestion
    pname = "mosflm";
    version = "7.4.0";

    src = fetchurl {
      url = "https://www.mrc-lmb.cam.ac.uk/${pname}/${pname}/ver${builtins.replaceStrings ["."] [""] version}/pre-built/${pname}-linux-64-noX11.zip";
```
I think the code is documentation enough here. Also the comment would be outdated when we update the package.
