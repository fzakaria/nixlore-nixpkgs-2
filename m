From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-static-sites-client: init at 1.0.021731
Date: Fri, 02 Dec 2022 19:47:57 +0000
Message-ID: <204145.rc1038474953@nixpkgs.nixlore.dev>
In-Reply-To: <204145.patch.8909db923f2b@nixpkgs.nixlore.dev>
References: <204145@nixpkgs.nixlore.dev> <204145.patch.8909db923f2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204145#discussion_r1038474953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/azure-static-sites-client/default.nix b/pkgs/development/tools/azure-static-sites-client/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +    "x86_64-darwin" = fetchBinary "macOS";
> +  };
> +  isOldVersion = lib.versionOlder flavor.buildId "1.0.021611";
> +in
> +stdenv.mkDerivation rec {
> +  name = "${pname}-${versionFlavor}-${version}";
> +  pname = "StaticSitesClient";
> +  version = flavor.buildId;

```suggestion
  pname = "${pname}-${versionFlavor}";
  version = flavor.buildId;
```

name should always be ``${pname}-${version}``. Now we can no longer substitute pname but thats okay.
