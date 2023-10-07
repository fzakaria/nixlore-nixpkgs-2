From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prometheus-knot-exporter: 2021-08-21 -> 3.3.1; python310Packages.libknot: init at 3.3.1
Date: Sat, 07 Oct 2023 23:19:12 +0000
Message-ID: <258047.rc1349586664@nixpkgs.nixlore.dev>
In-Reply-To: <258047.patch.514a558d64ab@nixpkgs.nixlore.dev>
References: <258047@nixpkgs.nixlore.dev> <258047.patch.514a558d64ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258047#discussion_r1349586664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libknot/default.nix b/pkgs/development/python-modules/libknot/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    inherit pname version;
> +    hash = "sha256-zoaDzqTj31wHsGCz/Qw/2J0bQ9CtkWqlSHb4y+JV8U8=";
> +  };
> +
> +  postPatch = ''
> +    substituteInPlace libknot/__init__.py \
> +      --replace "libknot%s.dylib" "${knot-dns.out}/lib/libknot%s.dylib" \
> +      --replace "libknot.so%s" "${knot-dns.out}/lib/libknot.so%s"

```suggestion
      --replace "libknot%s.dylib" "${lib.getLib knot-dns}/lib/libknot%s.dylib" \
      --replace "libknot.so%s" "${lib.getLib knot-dns}/lib/libknot.so%s"
```
this should be robust for the future
