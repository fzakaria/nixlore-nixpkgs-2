From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman: remove wrapper (again)
Date: Mon, 27 Feb 2023 16:48:48 +0000
Message-ID: <218355.rc1119015156@nixpkgs.nixlore.dev>
In-Reply-To: <218355.patch.f2b86d13015e@nixpkgs.nixlore.dev>
References: <218355@nixpkgs.nixlore.dev> <218355.patch.f2b86d13015e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218355#discussion_r1119015156
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
> @@ -14,10 +14,52 @@
> [...]
>  , testers
>  , podman
>  }:
> +let
> +  # do not add qemu to this wrapper, store paths get written to the podman vm config and break when GCed
>  
> +  binPath = lib.makeBinPath ([
> +  ] ++ lib.optionals stdenv.isLinux [

```suggestion
  binPath = lib.makeBinPath (
  lib.optionals stdenv.isLinux [
```
