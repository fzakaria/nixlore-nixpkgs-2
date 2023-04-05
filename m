From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bilibili: init at 1.9.2-1
Date: Wed, 05 Apr 2023 10:51:19 +0000
Message-ID: <224794.rc1158351171@nixpkgs.nixlore.dev>
In-Reply-To: <224794.patch.c5a3aeba6fe5@nixpkgs.nixlore.dev>
References: <224794@nixpkgs.nixlore.dev> <224794.patch.c5a3aeba6fe5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224794#discussion_r1158351171
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/bilibili/default.nix b/pkgs/applications/video/bilibili/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +, ...
> +} @ args:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bilibili";
> +  version = "1.9.2-1";
> +  src = fetchurl {
> +    url = "https://github.com/msojocs/bilibili-linux/releases/download/v1.9.2-1/io.github.msojocs.bilibili_1.9.2-1_amd64.deb";

```suggestion
    url = "https://github.com/msojocs/bilibili-linux/releases/download/v${version}/io.github.msojocs.bilibili_${version}_amd64.deb";
```
