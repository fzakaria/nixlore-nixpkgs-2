From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathpix-snipping-tool: init at 02.04.0002
Date: Sun, 21 Mar 2021 02:53:26 +0000
Message-ID: <93582.rc598211422@nixpkgs.nixlore.dev>
In-Reply-To: <93582.patch.f782214869f2@nixpkgs.nixlore.dev>
References: <93582@nixpkgs.nixlore.dev> <93582.patch.f782214869f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93582#discussion_r598211422
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathpix-snipping-tool/default.nix b/pkgs/applications/science/math/mathpix-snipping-tool/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  unpackPhase = ''
> +    runHook preUnpack
> +    unsquashfs "$src" 'usr/bin/mathpix-snipping-tool' 'meta/gui/mathpix-snipping-tool.desktop' 'meta/gui/icon.svg'
> +    cd squashfs-root
> +    runHook postUnpack
> +  '';
> +
> +  libPath = stdenv.lib.makeLibraryPath [

```suggestion
  libPath = lib.makeLibraryPath [
```
