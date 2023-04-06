From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apptainer Cannot open pixbuf loader module file
Date: Thu, 06 Apr 2023 03:04:13 +0000
Message-ID: <224828.c1498425800@nixpkgs.nixlore.dev>
In-Reply-To: <224828@nixpkgs.nixlore.dev>
References: <224828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224828#issuecomment-1498425800
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just went through the warning again. I guess it's caused by `/nix/store` not being mounted. A quick fix might be `--bind /nix/store`. I haven't test it yet.

Apptainer (Singularity) automatically binds several directories including `$PWD` and `$HOME`, but `/nix/store` is apparently not one of them. The second line of the error message

```
(nw:1054484): GdkPixbuf-WARNING **: 22:46:35.598: Cannot open pixbuf loader module file '/nix/store/pc2pasl8bbb6ff5mf7vfjzpii2mvg996-gdk-pixbuf-loaders.cache': No such file or directory
```

suggests that a file `/nix/store/pc2pasl8bbb6ff5mf7vfjzpii2mvg996-gdk-pixbuf-loaders.cache`, which is a Nix store path, is missing. The program must have seen it somewhere (probably inside a configuration in your home directory or current working directory) but couldn't find it. Since the guest system is Debian, it should be safe to just bind the store.

If it works and you want to make this behavior default, you could add a line in `apptainer.conf`:
```apptainer.conf
bind path = /nix/store
```
The configuration functionality of the `programs.singularity` NixOS module hasn't been implemented yet. I encountered #200744 during the development. As a workaround, you could override the package.

```
apptainer.overrideAttrs (prevAttrs: {
  postFixup = prevAttrs.postFixup or "" + ''
    sed '4ibind path = /nix/store' $out/etc/apptainer/apptainer.conf
  '';
})
```

or point to a configuration file outside the package:

```
apptainer.overrideAttrs (prevAttrs: {
  postFixup = prevAttrs.postFixup or "" + ''
    ln -sf /path/to/your/apptainer.conf $out/etc/apptainer/apptainer.conf
  '';
})
```
