From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raft-canonical: ignore broken test
Date: Tue, 02 Aug 2022 13:59:14 +0000
Message-ID: <184524.rc935632971@nixpkgs.nixlore.dev>
In-Reply-To: <184524.patch.b693f928f0c9@nixpkgs.nixlore.dev>
References: <184524@nixpkgs.nixlore.dev> <184524.patch.b693f928f0c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184524#discussion_r935632971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/raft-canonical/default.nix b/pkgs/development/libraries/raft-canonical/default.nix
> @@ -16,6 +16,14 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  # Ignore broken test, likely not causing huge breakage
> +  # (https://github.com/canonical/raft/issues/292)
> +  prePatch = ''

```suggestion
  postPatch = ''
```
