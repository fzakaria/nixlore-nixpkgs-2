From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: support macOS (work in progress)
Date: Mon, 03 Apr 2023 05:41:41 +0000
Message-ID: <224440.rc1155501611@nixpkgs.nixlore.dev>
In-Reply-To: <224440.patch.eff6275b6d65@nixpkgs.nixlore.dev>
References: <224440@nixpkgs.nixlore.dev> <224440.patch.eff6275b6d65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224440#discussion_r1155501611
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/ovftool/default.nix b/pkgs/tools/virtualization/ovftool/default.nix
> @@ -119,14 +158,16 @@ stdenv.mkDerivation rec {
>      # binary wrapper; note that LC_CTYPE is defaulted to en_US.UTF-8 by
>      # VMWare's wrapper script. We use C.UTF-8 instead.
>      install -m 755 -d "$out/bin"
> -    makeWrapper "$out/libexec/${pname}/ovftool.bin" "$out/bin/ovftool" \
> +    makeWrapper "$out/libexec/${pname}/$ovftool_bin" "$out/bin/ovftool" \
>        --set-default LC_CTYPE C.UTF-8 \
> -      --prefix LD_LIBRARY_PATH : "$out/lib"
> +      --prefix ${if stdenv.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH"} : ${if stdenv.isDarwin then "$out/lib/ovftool" else "$out/lib"}

I have no idea how to handle the dylib version of autoPatchelf on OS X. This builds and iI get a bunch of this:

`/nix/store/7i52bc3x91b5pnrjpnwf80b1px41dlbb-ovftool-4.5.0-20459872/lib/ovftool/libgoogleurl.59.0.30.45.2.dylib: fixing dylib`

But then I get this during testPhase.

```
dyld: Library not loaded: @loader_path/lib/libcares.2.dylib
  Referenced from: /nix/store/7i52bc3x91b5pnrjpnwf80b1px41dlbb-ovftool-4.5.0-20459872/libexec/ovftool/ovftool
  Reason: image not found
```
