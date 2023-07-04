From: "dbalan" <dbalan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roam-research: init at 0.0.18
Date: Tue, 04 Jul 2023 20:57:40 +0000
Message-ID: <212480.rc1252354657@nixpkgs.nixlore.dev>
In-Reply-To: <212480.rc1088801029@nixpkgs.nixlore.dev>
References: <212480@nixpkgs.nixlore.dev> <212480.rc1088801029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212480#discussion_r1252354657
X-GitHub-Login: dbalan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/roam-research/default.nix b/pkgs/applications/office/roam-research/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p "$out/bin"
> +    mv opt "$out/"
> +
> +    ln -s "$out/opt/Roam Research/roam-research" "$out/bin/roam-research"
> +    patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath "${libPath}:$out/opt/Roam Research:\$ORIGIN" "$out/opt/Roam Research/roam-research"

@NickCao I tried using `autoPatchelfHook` however the binary coredumps, was not successful in identifying exactly why. These are the logs from console

```
APPIMAGE env is not defined, current application is not an AppImage
Starting server on port 3333
Listening on port 3333
[23450:0704/225542.944439:ERROR:object_proxy.cc(623)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.InvalidArgs: No such interface “org.freedesktop.portal.FileChooser”
[23450:0704/225542.944476:ERROR:select_file_dialog_linux_portal.cc(274)] Failed to read portal version property
[1]    23450 trace trap (core dumped)  ./result/bin/roam-research
[23453:0100/000000.452793:ERROR:zygote_linux.cc(622)] Zygote could not fork: proc
```
