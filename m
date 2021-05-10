From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: set version to a valid datetime string
Date: Mon, 10 May 2021 23:07:36 +0000
Message-ID: <121786.rc629738438@nixpkgs.nixlore.dev>
In-Reply-To: <121786.patch.f05000302a03@nixpkgs.nixlore.dev>
References: <121786@nixpkgs.nixlore.dev> <121786.patch.f05000302a03@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121786#discussion_r629738438
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/minio/default.nix b/pkgs/servers/minio/default.nix
> @@ -1,8 +1,13 @@
> [...]
> +  # The web client verifies, that the server version is a valid datetime string:
> +  # https://github.com/minio/minio/blob/3a0e7347cad25c60b2e51ff3194588b34d9e424c/browser/app/js/web.js#L51-L53
> +  versionTimestamp = "2021-04-22T15:44:28Z";
> +in
>  buildGoModule rec {
>    pname = "minio";
> -  version = "2021-04-22T15-44-28Z";
> +  version = lib.replaceStrings [":"] ["-"] versionTimestamp;

```suggestion
  version = "2021-04-22T15-44-28Z";
```
