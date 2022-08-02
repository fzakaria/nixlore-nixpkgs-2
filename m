From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseaudio: add darwin support
Date: Tue, 02 Aug 2022 13:42:37 +0000
Message-ID: <184329.rc935612832@nixpkgs.nixlore.dev>
In-Reply-To: <184329.patch.fd031c029969@nixpkgs.nixlore.dev>
References: <184329@nixpkgs.nixlore.dev> <184329.patch.fd031c029969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184329#discussion_r935612832
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
> @@ -144,6 +151,11 @@ stdenv.mkDerivation rec {
>      wrapProgram $out/libexec/pulse/gsettings-helper \
>       --prefix XDG_DATA_DIRS : "$out/share/gsettings-schemas/${pname}-${version}" \
>       --prefix GIO_EXTRA_MODULES : "${lib.getLib dconf}/lib/gio/modules"
> +  '' + lib.optionalString (stdenv.isDarwin) ''
> +    for file in $out/lib/pulse*/modules/*.dylib; do
> +      ln -s "''$file" "''${file%.dylib}.so"
> +      ln -s "''$file" "$out/lib/pulseaudio/`basename ''$file .dylib`.so"

```suggestion
      ln -s "''$file" "$out/lib/pulseaudio/$(basename ''$file .dylib).so"
```
Please add a comment why we want to do this.
