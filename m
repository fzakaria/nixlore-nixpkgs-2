From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "podman: remove wrapper"
Date: Sun, 19 Feb 2023 19:51:20 +0000
Message-ID: <216769.rc1111310365@nixpkgs.nixlore.dev>
In-Reply-To: <216769.patch.26e8392b9cd9@nixpkgs.nixlore.dev>
References: <216769@nixpkgs.nixlore.dev> <216769.patch.26e8392b9cd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216769#discussion_r1111310365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman/default.nix b/pkgs/applications/virtualization/podman/default.nix
> @@ -14,52 +14,10 @@
> [...]
>  , testers
>  , podman
>  }:
> -let
> -  # do not add qemu to this wrapper, store paths get written to the podman vm config and break when GCed
>  
> -  binPath = lib.makeBinPath ([
> -  ] ++ lib.optionals stdenv.isLinux [

```suggestion
  binPath = lib.makeBinPath (lib.optionals stdenv.isLinux [
```
