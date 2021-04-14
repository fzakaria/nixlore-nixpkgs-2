From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add podgrab package and module
Date: Wed, 14 Apr 2021 17:37:23 +0000
Message-ID: <119443.rc613446597@nixpkgs.nixlore.dev>
In-Reply-To: <119443.patch.1144486f3a33@nixpkgs.nixlore.dev>
References: <119443@nixpkgs.nixlore.dev> <119443.patch.1144486f3a33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119443#discussion_r613446597
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/podgrab/default.nix b/pkgs/servers/misc/podgrab/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-xY9xNuJhkWPgtqA/FBVIp7GuWOv+3nrz6l3vaZVLlIE=";
> +
> +  postInstall = ''
> +    mkdir -p $out/share/
> +    ln -s -r "$src/client" "$out/share/"
> +    ln -s -r "$src/webassets" "$out/share/"

```suggestion
    cp -r $src/client $out/share/
    cp -r $src/webassets $out/share/
```
