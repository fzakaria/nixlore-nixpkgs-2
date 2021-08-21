From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] foomatic-db ppd files
Date: Sat, 21 Aug 2021 10:54:23 +0000
Message-ID: <133537.rc693339649@nixpkgs.nixlore.dev>
In-Reply-To: <133537.patch.cd4c8d63f569@nixpkgs.nixlore.dev>
References: <133537@nixpkgs.nixlore.dev> <133537.patch.cd4c8d63f569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133537#discussion_r693339649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/foomatic-db-engine/default.nix b/pkgs/misc/cups/drivers/foomatic-db-engine/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +  configureFlags = [
> +    "--sysconfdir=${placeholder "out"}/etc"
> +    "LIBDIR=${placeholder "out"}/share/foomatic"
> +    "LIB_CUPS=${placeholder "out"}/lib/cups"
> +    "PERLPREFIX=${placeholder "out"}"
> +  ];
> +
> +  preInstall = ''mkdir -vp "${placeholder "out"}/lib/cups"'';

```suggestion
  preInstall = ''
    mkdir -vp "${placeholder "out"}/lib/cups"
  '';
```
