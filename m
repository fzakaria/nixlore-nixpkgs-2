From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jibri: init at 8.0-93-g51fe7a2
Date: Sat, 21 Aug 2021 00:33:39 +0000
Message-ID: <134237.rc693275776@nixpkgs.nixlore.dev>
In-Reply-To: <134237.patch.5111ac576445@nixpkgs.nixlore.dev>
References: <134237@nixpkgs.nixlore.dev> <134237.patch.5111ac576445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134237#discussion_r693275776
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jibri/default.nix b/pkgs/servers/jibri/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  version = "8.0-93-g51fe7a2";
> +  src = fetchurl {
> +    url = "https://download.jitsi.org/stable/${pname}_${version}-1_all.deb";
> +    sha256 = "1w78aa3rfdc4frb68ymykrbazxqrcv8mcdayqmcb72q1aa854c7j";
> +  };
> +in
> +stdenv.mkDerivation {
> +  inherit pname version src;

```suggestion
stdenv.mkDerivation rec {
  pname = "jibri";
  version = "8.0-93-g51fe7a2";

  src = fetchurl {
    url = "https://download.jitsi.org/stable/jibri_${version}-1_all.deb";
    sha256 = "1w78aa3rfdc4frb68ymykrbazxqrcv8mcdayqmcb72q1aa854c7j";
  };
```
