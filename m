From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] flutter/dart: remove non-stable versions and bump
Date: Mon, 25 Jan 2021 12:36:47 +0000
Message-ID: <109477.rc563690912@nixpkgs.nixlore.dev>
In-Reply-To: <109477.patch.5f72a823deea@nixpkgs.nixlore.dev>
References: <109477@nixpkgs.nixlore.dev> <109477.patch.5f72a823deea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109477#discussion_r563690912
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
> @@ -1,40 +1,25 @@
> [...]
> -    filename = "flutter_linux_${version}-${channel}.tar.xz";
> -    sha256Hash = "166qb4qbv051bc71yj7c0vrkamhvzz3fp3mz318qzm947mydwjj5";
> -    patches = getPatches ./patches/dev;
> -    dart = dart_dev;
> +    patches = getPatches ./patches;
> +    src = fetchurl {
> +      url =
> +        "https://storage.googleapis.com/flutter_infra/releases/${channel}/linux/${filename}";

```suggestion
      url = "https://storage.googleapis.com/flutter_infra/releases/${channel}/linux/${filename}";
```
