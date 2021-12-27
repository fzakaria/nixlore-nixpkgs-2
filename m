From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neo: init at 0.6
Date: Mon, 27 Dec 2021 17:13:01 +0000
Message-ID: <150981.rc775582496@nixpkgs.nixlore.dev>
In-Reply-To: <150981.patch.16f9d42ea318@nixpkgs.nixlore.dev>
References: <150981@nixpkgs.nixlore.dev> <150981.patch.16f9d42ea318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150981#discussion_r775582496
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/neo/default.nix b/pkgs/applications/misc/neo/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "neo";
> +  version = "0.6";
> +
> +  src = fetchurl {
> +    url =
> +      "https://github.com/st3w/${pname}/releases/download/v${version}/${pname}-${version}.tar.gz";

```suggestion
    url = "https://github.com/st3w/neo/releases/download/v${version}/neo-${version}.tar.gz";
```
Url on one line is more consistent with formatting in nixpkgs. 

Substituting the name with `pname` only makes it more unreadable imo and it's longer than the 3 letters `neo` has.
