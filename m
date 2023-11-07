From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] preload: init at 0.6.4
Date: Tue, 07 Nov 2023 03:02:09 +0000
Message-ID: <260902.rc1384295350@nixpkgs.nixlore.dev>
In-Reply-To: <260902.r1716698707@nixpkgs.nixlore.dev>
References: <260902@nixpkgs.nixlore.dev> <260902.r1716698707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260902#discussion_r1384295350
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/preload/default.nix b/pkgs/misc/preload/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "preload";
> +  version = "0.6.4";
> +
> +  src = fetchzip {
> +    url =
> +      "http://downloads.sourceforge.net/sourceforge/${pname}/${pname}-${version}.tar.gz";

```suggestion
      "mirror://sourceforge/preload/preload-${version}.tar.gz";
```

* uses SF mirror rather than using hardcoded http download link
* `pname` is semantically different from repo/project name
