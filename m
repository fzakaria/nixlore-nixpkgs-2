From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Tue, 20 Jun 2023 11:51:21 +0000
Message-ID: <217229.rc1235152486@nixpkgs.nixlore.dev>
In-Reply-To: <217229@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1235152486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/default.nix b/pkgs/development/tools/zigmod/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +  '';
> +
> +  depsDir = "zig-cache/zigmod";
> +
> +  deps = stdenv.mkDerivation {
> +    inherit src postUnpack preBuild;
> +
> +    name = "${pname}-deps-${version}.tar.gz";

```suggestion
    name = "${pname}-deps-${version}.tar.gz";
    inherit pname version src postUnpack preBuild;
```
this way we keep the file extension while also having pname+version
