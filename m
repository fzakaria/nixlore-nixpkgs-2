From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: refactor, add service and electron app
Date: Thu, 22 Jun 2023 13:36:16 +0000
Message-ID: <238857.rc1238541896@nixpkgs.nixlore.dev>
In-Reply-To: <238857.patch.82fc0c6e96d9@nixpkgs.nixlore.dev>
References: <238857@nixpkgs.nixlore.dev> <238857.patch.82fc0c6e96d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238857#discussion_r1238541896
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pritunl-client/default.nix b/pkgs/tools/networking/pritunl-client/default.nix
> @@ -1,27 +1,144 @@
> [...]
> +
> +    postPatch = ''
> +      sed -i -E 's|#!\s*(/usr)?/bin/(env )?bash\b|#! ${runtimeShell}|g' service/profile/scripts.go
> +    ''
> +    + lib.optionalString stdenv.isLinux ''
> +      sed -i -E 's|(/usr)?/s?bin/busctl\b|busctl|g' service/profile/scripts.go
> +      sed -i -E 's|(/usr)?/s?bin/resolvectl\b|resolvectl|g' service/profile/scripts.go
> +      sed -i -E 's|(/usr)?/s?bin/ip\b|ip|g' service/profile/scripts.go

```suggestion
      sed -Ei service/profile/scripts.go \
        -e 's|(/usr)?/s?bin/busctl\b|busctl|g' \
        -e 's|(/usr)?/s?bin/resolvectl\b|resolvectl|g' \
        -e 's|(/usr)?/s?bin/ip\b|ip|g' 
```
