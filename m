From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: 8.0.33-53.BETA -> 8.0.34-stable
Date: Thu, 20 May 2021 18:04:47 +0000
Message-ID: <123515.rc636338705@nixpkgs.nixlore.dev>
In-Reply-To: <123515.patch.720de418f70a@nixpkgs.nixlore.dev>
References: <123515@nixpkgs.nixlore.dev> <123515.patch.720de418f70a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123515#discussion_r636338705
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password-gui/default.nix b/pkgs/applications/misc/1password-gui/default.nix
> @@ -1,77 +1,116 @@
> [...]
> -      --add-flags "$out/share/${pname}/resources/app.asar" \
> -      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibs}"
> +      interp="$(cat $NIX_CC/nix-support/dynamic-linker)"
> +      patchelf --set-interpreter $interp $out/share/1password/{1password,1Password-BrowserSupport,1Password-KeyringHelper}
> +      patchelf --set-rpath $rpath:$out/share/1password $out/share/1password/{1password,1Password-BrowserSupport,1Password-KeyringHelper}
> +      for file in $(find $out -type f -name \*.so\* ); do
> +        patchelf --set-rpath $rpath:$out/share/1password $file
> +      done

It's broken now:

```
$ results/_1password-gui/bin/1password 
/nix/store/xlxqx3nzpl39f5m3m9bzxcxz8iz7h1gi-1password-8.0.34/share/1password/1password: error while loading shared libraries: libgobject-2.0.so.0: cannot open shared object file: No such file or directory
```

Antiquotation is needed, since `rpath` is now only a Nix binding and not a shell variable.

```suggestion
      patchelf --set-rpath ${rpath}:$out/share/1password $out/share/1password/{1password,1Password-BrowserSupport,1Password-KeyringHelper}
      for file in $(find $out -type f -name \*.so\* ); do
        patchelf --set-rpath ${rpath}:$out/share/1password $file
      done
```
