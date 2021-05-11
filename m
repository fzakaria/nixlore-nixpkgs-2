From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: set version to a valid datetime string
Date: Tue, 11 May 2021 09:56:08 +0000
Message-ID: <121786.rc630024201@nixpkgs.nixlore.dev>
In-Reply-To: <121786.patch.f05000302a03@nixpkgs.nixlore.dev>
References: <121786@nixpkgs.nixlore.dev> <121786.patch.f05000302a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121786#discussion_r630024201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
> @@ -1,5 +1,14 @@
> [...]
> +let
> +  # The web client verifies, that the server version is a valid datetime string:
> +  # https://github.com/minio/minio/blob/3a0e7347cad25c60b2e51ff3194588b34d9e424c/browser/app/js/web.js#L51-L53
> +  versionToTimestamp = version:
> +    let
> +      splitTS = builtins.elemAt (builtins.split "(.*)(T.*)" version) 1;
> +    in
> +    builtins.concatStringsSep "" [ (builtins.elemAt splitTS 0) (builtins.replaceStrings [ "-" ] [ ":" ] (builtins.elemAt splitTS 1)) ];

Please add a comment with an example like:

```
2021-04-22T15-44-28Z -> ?
```
