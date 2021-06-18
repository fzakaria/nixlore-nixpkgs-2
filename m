From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] jitsi-meet: stable/jitsi-meet_5390 -> stable/jitsi-meet_5963
Date: Fri, 18 Jun 2021 15:59:05 +0000
Message-ID: <127236.rc654539479@nixpkgs.nixlore.dev>
In-Reply-To: <127236.patch.680b704f4630@nixpkgs.nixlore.dev>
References: <127236@nixpkgs.nixlore.dev> <127236.patch.680b704f4630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127236#discussion_r654539479
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/jitsi-meet-prosody/default.nix b/pkgs/misc/jitsi-meet-prosody/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  version = "1.0.5056";
> +  src = fetchurl {
> +    url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
> +    sha256 = "06qxa9h2ry92xrk2jklp76nv3sl8nvykdvsqmhn33lz6q6vmw2xr";
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version src;

```suggestion
stdenv.mkDerivation rec {
  pname = "jitsi-meet-prosody";
  version = "1.0.5056";

  src = fetchurl {
    url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
    sha256 = "06qxa9h2ry92xrk2jklp76nv3sl8nvykdvsqmhn33lz6q6vmw2xr";
  };
```
Don't be afraid of rec.
