From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add fetchpijul function.
Date: Thu, 13 Jul 2023 21:52:27 +0000
Message-ID: <240808.rc1263084590@nixpkgs.nixlore.dev>
In-Reply-To: <240808.patch.080e97c7f970@nixpkgs.nixlore.dev>
References: <240808@nixpkgs.nixlore.dev> <240808.patch.080e97c7f970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240808#discussion_r1263084590
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchpijul/default.nix b/pkgs/build-support/fetchpijul/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +else if hash != "" && sha256 != "" then
> +  throw "Only one of sha256 or hash can be set"
> +else
> +  stdenvNoCC.mkDerivation {
> +    inherit name;
> +    nativeBuildInputs = [ pijul ];
> +
> +    dontUnpack = true;

```suggestion
    dontUnpack = true;
    dontConfigure = true;
    dontBuild = true;
```
