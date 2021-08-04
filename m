From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termius: switch to a snap source
Date: Wed, 04 Aug 2021 14:55:32 +0000
Message-ID: <132557.rc682695922@nixpkgs.nixlore.dev>
In-Reply-To: <132557.patch.5ff54697d04c@nixpkgs.nixlore.dev>
References: <132557@nixpkgs.nixlore.dev> <132557.patch.5ff54697d04c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132557#discussion_r682695922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/termius/default.nix b/pkgs/applications/networking/termius/default.nix
> @@ -12,13 +12,15 @@
> [...]
>    src = fetchurl {
> -    # find the latest version by
> -    # curl https://deb.termius.com/dists/squeeze/main/binary-amd64/Packages
> -    url = "https://deb.termius.com/pool/main/t/termius-app/termius-app_${version}_amd64.deb";
> -    sha256 = "013nli61bk4x4hkhr6gcpzm1y8ycmqk3vr7q0w2dn2bfdwjg559v";
> +    # find the latest version with
> +    # curl -H 'X-Ubuntu-Series: 16' https://api.snapcraft.io/api/v1/snaps/details/termius-app | jq '.version'
> +    # url

```suggestion
    # and the url with
```
