From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c2ffi: init at 2021-06-16
Date: Sun, 20 Jun 2021 15:48:19 +0000
Message-ID: <119564.rc654954016@nixpkgs.nixlore.dev>
In-Reply-To: <119564.patch.aaeb941fcc28@nixpkgs.nixlore.dev>
References: <119564@nixpkgs.nixlore.dev> <119564.patch.aaeb941fcc28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119564#discussion_r654954016
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/c2ffi/default.nix b/pkgs/development/tools/misc/c2ffi/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +let
> +  c2ffiBranch = "llvm-11.0.0";
> +  llvmPackages = llvmPackages_11;
> +in
> +
> +llvmPackages.stdenv.mkDerivation {
> +  pname = "c2ffi";
> +  version = c2ffiBranch + "-unstable-2021-04-15";

```suggestion
  pname = "c2ffi-${c2ffiBranch}";
  version = "unstable-2021-04-15";
```
