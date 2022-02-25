From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] hadoop: add aarch64 support
Date: Fri, 25 Feb 2022 04:37:01 +0000
Message-ID: <158613.rc814468929@nixpkgs.nixlore.dev>
In-Reply-To: <158613.patch.2cf96863d1ba@nixpkgs.nixlore.dev>
References: <158613@nixpkgs.nixlore.dev> <158613.patch.2cf96863d1ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158613#discussion_r814468929
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -1,23 +1,41 @@
> [...]
> +      platformUrlSuffix = optionalString stdenv.isAarch64 "-aarch64";
> +    in
>      stdenv.mkDerivation rec {
>        inherit pname version jdk libPatches untarDir openssl;
>        src = fetchurl {
> -        url = "mirror://apache/hadoop/common/hadoop-${version}/hadoop-${version}.tar.gz";
> -        inherit sha256;
> +        url = "mirror://apache/hadoop/common/hadoop-${version}/hadoop-${version}${platformUrlSuffix}.tar.gz";

```suggestion
        url = "mirror://apache/hadoop/common/hadoop-${version}/hadoop-${version}"
          + optionalString stdenv.isAarch64 "-aarch64" + ".tar.gz";
```

`platformUrlSuffix` is only used once, so the let is unnecessary.
