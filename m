From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wrappers: fix applying capabilities
Date: Thu, 14 Jan 2021 08:27:38 +0000
Message-ID: <109342.rc557187591@nixpkgs.nixlore.dev>
In-Reply-To: <109342.patch.dbd05a528960@nixpkgs.nixlore.dev>
References: <109342@nixpkgs.nixlore.dev> <109342.patch.dbd05a528960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109342#discussion_r557187591
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/wrapper.nix b/nixos/modules/security/wrappers/wrapper.nix
> @@ -0,0 +1,21 @@
> [...]
> +# $ nix-build -E 'with import <nixpkgs> {}; pkgs.callPackage ./wrapper.nix { parentWrapperDir = "/run/wrappers"; debug = true; }'
> +stdenv.mkDerivation {
> +  name = "security-wrapper";
> +  buildInputs = [ linuxHeaders ];
> +  dontUnpack = true;
> +  hardeningEnable = [ "pie" ];
> +  CFLAGS = [
> +    "-DWRAPPER_DIR=\"${parentWrapperDir}\""

Any reason to not do:

```suggestion
    ''-DWRAPPER_DIR="${parentWrapperDir}"''
```

?
