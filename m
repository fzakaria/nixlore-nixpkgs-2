From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: patch runtime dlopen calls
Date: Sun, 03 Jan 2021 10:49:38 +0000
Message-ID: <108032.c753598735@nixpkgs.nixlore.dev>
In-Reply-To: <108032@nixpkgs.nixlore.dev>
References: <108032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108032#issuecomment-753598735
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of the nits should have been addressed.

On 16:18 02.01.21, Florian Klink wrote:
> @flokli commented on this pull request.
> 
> LGTM in general. Some spelling nitpicks, and minor remarks.
> 
> > @@ -160,6 +160,88 @@ stdenv.mkDerivation {
>        --replace \
>        "find_program('objcopy'" \
>        "find_program('${stdenv.cc.bintools.targetPrefix}objcopy'"
> +  '' + (let
> +
> +    # The folllowing dlopen patches ensures that all the features that are
> 
> ```suggestion
>     # The folllowing dlopen patches ensure that all the features that are
> ```
> 
> > +      { name = "libpwquality.so.1"; pkg = null; }
> +
> +      # Only include cryptsetup if it is enabled. We might not be able to
> +      # provide it during "bootstrap" in e.g. the minimal systemd build as
> +      # cryptsetup has udev (aka systemd) in it's dependencies.
> +      { name = "libcryptsetup.so.12"; pkg = if withCryptsetup then cryptsetup else null; }
> +
> +      # We are using libidn2 so we only provide that and ignore the others.
> +      # Systemd does this decision during configure time and uses ifdef's to
> +      # enable specific branches. We can safely ignore (nuke) the libidn "v1"
> +      # libraries.
> +      { name = "libidn2.so.0"; pkg = libidn2; }
> +      { name = "libidn.so.12"; pkg = null; }
> +      { name = "libidn.so.11"; pkg = null; }
> +
> +      # journalctl --grep require libpcre so lets provide it
> 
> ```suggestion
>       # journalctl --grep requires libpcre2 so let's provide it
> ```
> 
> > +      { name = "libidn.so.12"; pkg = null; }
> +      { name = "libidn.so.11"; pkg = null; }
> +
> +      # journalctl --grep require libpcre so lets provide it
> +      { name = "libpcre2-8.so.0"; pkg = pcre2; }
> +    ];
> +
> +    patchDlOpen = dl: if dl.pkg == null then ''
> +      # remove the dependency on the library by replacing it with an invalid path
> +      for file in $(grep -lr 'dlopen("${dl.name}"' src); do
> +        echo "patching dlopen(\"${dl.name}\", …) in $file"
> +        substituteInPlace "$file" --replace 'dlopen("${dl.name}"' 'dlopen("/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-not-implemented/${dl.name}"'
> +      done
> +    '' else ''
> +      # ensure that the library we provide actually exists
> +      if ! [ -e ${lib.getLib dl.pkg}/lib/${dl.name} ]; then
> 
> ```suggestion
>       if ! [ -e ${lib.makeLibraryPath [dl.pkg]}/${dl.name} ]; then
> ```
> 
> this will automatically call getLib and append the lib suffix.
> 
> > +
> +    patchDlOpen = dl: if dl.pkg == null then ''
> +      # remove the dependency on the library by replacing it with an invalid path
> +      for file in $(grep -lr 'dlopen("${dl.name}"' src); do
> +        echo "patching dlopen(\"${dl.name}\", …) in $file"
> +        substituteInPlace "$file" --replace 'dlopen("${dl.name}"' 'dlopen("/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-not-implemented/${dl.name}"'
> +      done
> +    '' else ''
> +      # ensure that the library we provide actually exists
> +      if ! [ -e ${lib.getLib dl.pkg}/lib/${dl.name} ]; then
> +        echo 'The shared library `${lib.getLib dl.pkg}/lib/${dl.name}` does not exist but was given as subtitute for `${dl.name}`'
> +        exit 1
> +      fi
> +      # make the path to the dependency explicit
> +      for file in $(grep -lr 'dlopen("${dl.name}"' src); do
> +        echo "patching dlopen(\"${dl.name}\", …) in $file"
> 
> ```suggestion
>         echo "patching dlopen(\"${dl.name}\", …) in $file to ${lib.makeLibraryPath [dl.pkg]}/${dl.name}…"
> ```
> shouldn't hurt to show where we pick the .so from.

Yeah, I've added that to both cases:

```
patching dlopen("libxkbcommon.so.0", …) in src/locale/localed.c to an invalid store path (/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-not-implemented/libxkbcommon.so.0)…
patching dlopen("libqrencode.so.4", …) in src/shared/qrcode-util.c to an invalid store path (/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-not-implemented/libqrencode.so.4)…
patching dlopen("libpwquality.so.1", …) in src/shared/pwquality-util.c to an invalid store path (/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-not-implemented/libpwquality.so.1)…
patching dlopen("libcryptsetup.so.12", …) in src/shared/cryptsetup-util.c to /nix/store/mk4vvqdflib9pgh7ljvxa1w9g29gf1yh-cryptsetup-2.3.4/lib/libcryptsetup.so.12…
patching dlopen("libidn2.so.0", …) in src/shared/idn-util.c to /nix/store/0cbzck6xac05rpg8wnz943vmikl1ws1d-libidn2-2.3.0/lib/libidn2.so.0…
patching dlopen("libidn.so.12", …) in src/shared/idn-util.c to an invalid store path (/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-not-implemented/libidn.so.12)…
patching dlopen("libidn.so.11", …) in src/shared/idn-util.c to an invalid store path (/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-not-implemented/libidn.so.11)…
patching dlopen("libpcre2-8.so.0", …) in src/journal/pcre2-dlopen.c to /nix/store/wz02m7d46hznxzv3wlgppz1syzs9wsmc-pcre2-10.36/lib/libpcre2-8.so.0…
```



> 
> > +    patchDlOpen = dl: if dl.pkg == null then ''
> +      # remove the dependency on the library by replacing it with an invalid path
> +      for file in $(grep -lr 'dlopen("${dl.name}"' src); do
> +        echo "patching dlopen(\"${dl.name}\", …) in $file"
> +        substituteInPlace "$file" --replace 'dlopen("${dl.name}"' 'dlopen("/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-not-implemented/${dl.name}"'
> +      done
> +    '' else ''
> +      # ensure that the library we provide actually exists
> +      if ! [ -e ${lib.getLib dl.pkg}/lib/${dl.name} ]; then
> +        echo 'The shared library `${lib.getLib dl.pkg}/lib/${dl.name}` does not exist but was given as subtitute for `${dl.name}`'
> +        exit 1
> +      fi
> +      # make the path to the dependency explicit
> +      for file in $(grep -lr 'dlopen("${dl.name}"' src); do
> +        echo "patching dlopen(\"${dl.name}\", …) in $file"
> +        substituteInPlace "$file" --replace 'dlopen("${dl.name}"' 'dlopen("${lib.getLib dl.pkg}/lib/${dl.name}"'
> 
> ```suggestion
>         substituteInPlace "$file" --replace 'dlopen("${dl.name}"' 'dlopen("${lib.makeLibraryPath [dl.pkg]}/${dl.name}"'
> ```
> 
> And now we use it again - maybe create a variable once and interpolate it in all three places?
> 
> > +
> +      # We are using libidn2 so we only provide that and ignore the others.
> +      # Systemd does this decision during configure time and uses ifdef's to
> +      # enable specific branches. We can safely ignore (nuke) the libidn "v1"
> +      # libraries.
> +      { name = "libidn2.so.0"; pkg = libidn2; }
> +      { name = "libidn.so.12"; pkg = null; }
> +      { name = "libidn.so.11"; pkg = null; }
> +
> +      # journalctl --grep require libpcre so lets provide it
> +      { name = "libpcre2-8.so.0"; pkg = pcre2; }
> +    ];
> +
> +    patchDlOpen = dl: if dl.pkg == null then ''
> +      # remove the dependency on the library by replacing it with an invalid path
> +      for file in $(grep -lr 'dlopen("${dl.name}"' src); do
> 
> I think the grep approach is fine for now, we can switch this to a coccinelle script as a followup.
> 
> -- 
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/108032#pullrequestreview-560661271
