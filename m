From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add Plasma Mobile Gear 21.05
Date: Sat, 02 Oct 2021 23:21:02 +0000
Message-ID: <125156.rc720741103@nixpkgs.nixlore.dev>
In-Reply-To: <125156.patch.b5651798b25f@nixpkgs.nixlore.dev>
References: <125156@nixpkgs.nixlore.dev> <125156.patch.b5651798b25f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125156#discussion_r720741103
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/kde/kpublictransport.nix b/pkgs/applications/kde/kpublictransport.nix
> @@ -0,0 +1,13 @@
> [...]
> +mkDerivation {
> +  pname = "kpublictransport";
> +  meta = {
> +    license = [ lib.licenses.cc0 ];
> +    maintainers = [ lib.maintainers.samueldr ];
> +  };
> +  nativeBuildInputs = [ extra-cmake-modules ];
> +}

```suggestion
{ lib,
, mkDerivation
, extra-cmake-modules
}:

mkDerivation {
  pname = "kpublictransport";

  nativeBuildInputs = [ extra-cmake-modules ];

  meta = with lib; {
    license = [ licenses.cc0 ];
    maintainers = [ maintainers.samueldr ];
  };
}
```
