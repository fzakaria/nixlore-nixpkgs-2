From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: refactor, add service and electron app
Date: Thu, 22 Jun 2023 13:38:47 +0000
Message-ID: <238857.rc1238545224@nixpkgs.nixlore.dev>
In-Reply-To: <238857.patch.82fc0c6e96d9@nixpkgs.nixlore.dev>
References: <238857@nixpkgs.nixlore.dev> <238857.patch.82fc0c6e96d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238857#discussion_r1238545224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/pritunl-client/default.nix b/pkgs/tools/networking/pritunl-client/default.nix
> @@ -1,27 +1,144 @@
> [...]
> +      mkdir -p $out/share/icons/
> +      cp -r resources_linux/icons $out/share/icons/hicolor
> +
> +      mkdir -p $out/share/applications/
> +      cp resources_linux/pritunl-client-electron.desktop $out/share/applications/
> +      substituteInPlace $out/share/applications/pritunl-client-electron.desktop \
> +        --replace "/usr/lib/pritunl_client_electron/Pritunl" "$out/bin/pritunl-client-electron"
> +    ''}

```suggestion
  '' + ''
```
