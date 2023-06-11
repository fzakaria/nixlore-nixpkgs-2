From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libuv: use finalAttrs instead of rec
Date: Sun, 11 Jun 2023 01:54:08 +0000
Message-ID: <237140.rc1225677048@nixpkgs.nixlore.dev>
In-Reply-To: <237140.patch.a267a535854d@nixpkgs.nixlore.dev>
References: <237140@nixpkgs.nixlore.dev> <237140.patch.a267a535854d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237140#discussion_r1225677048
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -22,14 +22,14 @@
> [...]
>    pname = "libuv";
>  
>    src = fetchFromGitHub {
> -    owner = pname;
> -    repo = pname;
> -    rev = "v${version}";
> +    owner = finalAttrs.pname;
> +    repo = finalAttrs.pname;

overriding `pname` should not change the source repo

```suggestion
    owner = "libuv";
    repo = "libuv";
```
