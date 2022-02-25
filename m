From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Fri, 25 Feb 2022 04:11:57 +0000
Message-ID: <158613.rc814461559@nixpkgs.nixlore.dev>
In-Reply-To: <158613.patch.2cf96863d1ba@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev> <158613.patch.2cf96863d1ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#discussion_r814461559
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -51,46 +69,54 @@ let
> [...]
> +        '' + optionalString stdenv.isLinux "patchelf --add-rpath ${jdk.home}/lib/server $out/lib/${untarDir}/lib/native/libnativetask.so.1.0.0";
> +        jdk = jdk11_headless;
> +      });
>    hadoop_3_2 = common rec {
>      pname = "hadoop";
>      version = "3.2.2";
> -    sha256 = "1hxq297cqvkfgz2yfdiwa3l28g44i2abv5921k2d6b4pqd33prwp";
> +    sha256 = {

```suggestion
    sha256.x86_64-linux = "1hxq297cqvkfgz2yfdiwa3l28g44i2abv5921k2d6b4pqd33prwp";
```
