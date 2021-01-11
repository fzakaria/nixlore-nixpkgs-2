From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.isgx: init at 2.11
Date: Mon, 11 Jan 2021 13:06:33 +0000
Message-ID: <109013.rc555033042@nixpkgs.nixlore.dev>
In-Reply-To: <109013.patch.5d5ed1a59cc4@nixpkgs.nixlore.dev>
References: <109013@nixpkgs.nixlore.dev> <109013.patch.5d5ed1a59cc4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109013#discussion_r555033042
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/isgx/default.nix b/pkgs/os-specific/linux/isgx/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  hardeningDisable = [ "pic" ];
> +
> +  nativeBuildInputs = kernel.moduleBuildDependencies;
> +
> +  makeFlags = [
> +    "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "ARCH=${stdenv.hostPlatform.platform.kernelArch}"
> +  ] ++ stdenv.lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) [

```suggestion
  ] ++ lib.optional (stdenv.hostPlatform != stdenv.buildPlatform) [
```
