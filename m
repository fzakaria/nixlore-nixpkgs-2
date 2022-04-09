From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] foundationdb: add branch 6.2
Date: Sat, 09 Apr 2022 15:56:00 +0000
Message-ID: <97683.rc846651161@nixpkgs.nixlore.dev>
In-Reply-To: <97683.patch.25a0138dede3@nixpkgs.nixlore.dev>
References: <97683@nixpkgs.nixlore.dev> <97683.patch.25a0138dede3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97683#discussion_r846651161
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/cmake62.nix b/pkgs/servers/foundationdb/cmake62.nix
> @@ -0,0 +1,130 @@
> [...]
> +        enableParallelBuilding = true;
> +        dontFixCmake = true;
> +
> +        cmakeFlags =
> +          [ "-DCMAKE_BUILD_TYPE=Release"
> +            (lib.optionalString officialRelease "-DFDB_RELEASE=TRUE")
> +
> +            # FIXME: why can't openssl be found automatically?

```suggestion
        cmakeFlags = [
          "-DCMAKE_BUILD_TYPE=Release"
          (lib.optionalString officialRelease "-DFDB_RELEASE=TRUE")

          # FIXME: why can't openssl be found automatically?
```
and so on
