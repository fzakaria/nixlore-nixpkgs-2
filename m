From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Mon, 25 Sep 2023 21:28:01 +0000
Message-ID: <247766.rc1336406017@nixpkgs.nixlore.dev>
In-Reply-To: <247766@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#discussion_r1336406017
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cairo/default.nix b/pkgs/development/libraries/cairo/default.nix
> @@ -1,171 +1,121 @@
> [...]
> +    lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
> +      "--cross-file=${crossFile}"
> +    ]
> +  );
> +
> +  postPatch = ''
> +    patchShebangs version.py
> +  '';

This script simply returns the apparent version number, and we can take control of this with:

```
  postPatch = let
    # despite the suffix this is not a python script - this allows
    # us to take control of the apparent version and avoid the
    # direct python dependency at the same time
    dummyVersionScript = writeShellScript "version.py" ''
      echo '${finalAttrs.version}'
    '';
  in ''
    rm version.py
    ln -s ${dummyVersionScript} version.py
  '';
```

don't know if it's really worth the fiddle though
