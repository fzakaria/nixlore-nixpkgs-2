From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.debianbts: init at 4.0.1
Date: Tue, 29 Aug 2023 19:12:55 +0000
Message-ID: <252173.rc1309253040@nixpkgs.nixlore.dev>
In-Reply-To: <252173.rc1309153175@nixpkgs.nixlore.dev>
References: <252173@nixpkgs.nixlore.dev> <252173.rc1309153175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252173#discussion_r1309253040
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysimplesoap/default.nix b/pkgs/development/python-modules/pysimplesoap/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  propagatedBuildInputs = [
> +    m2crypto
> +  ];
> +
> +  patches =
> +    let
> +      debianRevision = "5";  # The Debian package revision we get patches from
> +      fetchDebianPatch = { name, hash }: fetchpatch {

OK, I put something together real quick:
```nix
      fetchDebianPatch = { pname, version, debianVersion, name, hash, area ? "main" }: fetchpatch {
        url = "https://sources.debian.org/data/${area}/${substring 0 1 pname}/${pname}/${version}-${debianVersion}/debian/patches/${name}.patch";
        inherit hash;
      };
```

It isn't quite generic-enough, as I also need to deal with native Debian package, _i.e._ those where Debian is the upstream: they don't have a Debian version suffix... but likely don't have patch files either?
