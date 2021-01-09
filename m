From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] segger-ozone: init at 3.22a
Date: Sat, 09 Jan 2021 16:44:35 +0000
Message-ID: <108868.rc554446636@nixpkgs.nixlore.dev>
In-Reply-To: <108868.patch.b457c022536b@nixpkgs.nixlore.dev>
References: <108868@nixpkgs.nixlore.dev> <108868.patch.b457c022536b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108868#discussion_r554446636
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/segger-ozone/default.nix b/pkgs/development/tools/misc/segger-ozone/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +
> +    mkdir $out/bin
> +    ln -s $out/Ozone $out/bin
> +  '';
> +
> +  postFixup = ''
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$out/Ozone"
> +    patchelf --set-rpath ${rpath}:$out/lib "$out/Ozone"

```suggestion
    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" "$out/Ozone" \
      --set-rpath ${rpath}:$out/lib "$out/Ozone"
```

This should work. Did not test it.
