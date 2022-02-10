From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qFlipper: re-init at 0.8.2
Date: Thu, 10 Feb 2022 23:46:22 +0000
Message-ID: <159057.rc804246308@nixpkgs.nixlore.dev>
In-Reply-To: <159057.patch.23312fa24b56@nixpkgs.nixlore.dev>
References: <159057@nixpkgs.nixlore.dev> <159057.patch.23312fa24b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159057#discussion_r804246308
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/qflipper/default.nix b/pkgs/tools/misc/qflipper/default.nix
> @@ -1,31 +1,113 @@
> [...]
> +    #Flipper Zero DFU
> +    SUBSYSTEMS=="usb", ATTRS{idVendor}=="0483", ATTRS{idProduct}=="df11", ATTRS{manufacturer}=="STMicroelectronics", TAG+="uaccess"
> +  '';
> +
> +in
> +mkDerivation {
> +  name = "qFlipper";
> +  inherit version;

Using `name` is depricated, you should use `pname` and `version` instead:
```suggestion
mkDerivation rec {
  pname = "qflipper";
  version = "0.8.2";
```
If we use `mkDerivation rec` self-reference is allowed, so variables below can still call `version`. That way you don't have to inherit it.
