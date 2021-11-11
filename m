From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] synology-drive-client: init at 3.0.2
Date: Thu, 11 Nov 2021 13:42:51 +0000
Message-ID: <144706.rc747509283@nixpkgs.nixlore.dev>
In-Reply-To: <144706.patch.5a34c177d615@nixpkgs.nixlore.dev>
References: <144706@nixpkgs.nixlore.dev> <144706.patch.5a34c177d615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144706#discussion_r747509283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/synology/drive.nix b/pkgs/applications/networking/synology/drive.nix
> @@ -0,0 +1,91 @@
> [...]
> +    platforms = [ "x86_64-linux" "x86_64-darwin" ];
> +  };
> +  linux = stdenv.mkDerivation {
> +
> +    inherit pname version;
> +
> +    src = fetchurl {
> +      url = debImage;

```suggestion
      url = "${baseUrl}/${version}-${buildNumber}/Ubuntu/Installer/x86_64/synology-drive-client-${buildNumber}.x86_64.deb";
```
