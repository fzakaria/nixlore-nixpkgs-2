From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: add patch to enable building with linux kernel 5.11
Date: Sun, 11 Apr 2021 23:10:44 +0000
Message-ID: <118740.rc611259110@nixpkgs.nixlore.dev>
In-Reply-To: <118740.patch.8aa84bc5794a@nixpkgs.nixlore.dev>
References: <118740@nixpkgs.nixlore.dev> <118740.patch.8aa84bc5794a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118740#discussion_r611259110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/virtualbox/default.nix b/pkgs/os-specific/linux/virtualbox/default.nix
> @@ -14,6 +16,12 @@ stdenv.mkDerivation {
>    makeFlags = [ "INSTALL_MOD_PATH=$(out)" ];
>    installTargets = [ "install" ];
>  
> +  # VirtualBox 6.1.18 doesn't build with linux kernel 5.11.  This fix is based on
> +  # the discussion at https://forums.virtualbox.org/viewtopic.php?f=7&t=101860
> +  patches = optional (versionAtLeast kernel.version "5.11" && versionAtLeast "6.1.18" virtualbox.version) [

```suggestion
  patches = lib.optional (lib.versionAtLeast kernel.version "5.11" && lib.versionAtLeast "6.1.18" virtualbox.version) [
```
