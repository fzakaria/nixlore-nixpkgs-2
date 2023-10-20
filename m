From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hadoop: 3.3.5 -> 3.3.6, build container executor from source
Date: Fri, 20 Oct 2023 23:00:07 +0000
Message-ID: <256449.rc1367538619@nixpkgs.nixlore.dev>
In-Reply-To: <256449.patch.190f3903bb70@nixpkgs.nixlore.dev>
References: <256449@nixpkgs.nixlore.dev> <256449.patch.190f3903bb70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256449#discussion_r1367538619
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/containerExecutor.nix b/pkgs/applications/networking/cluster/hadoop/containerExecutor.nix
> @@ -0,0 +1,37 @@
> +{ version, stdenv, fetchurl, lib, cmake, openssl, platformAttrs, ... }:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "hadoop-yarn-containerexecutor";
> +  inherit version;
> +
> +  src = fetchurl {
> +    url = with finalAttrs; "mirror://apache/hadoop/common/hadoop-${finalAttrs.version}/hadoop-${finalAttrs.version}-src.tar.gz";

```suggestion
    url = "mirror://apache/hadoop/common/hadoop-${finalAttrs.version}/hadoop-${finalAttrs.version}-src.tar.gz";
```
