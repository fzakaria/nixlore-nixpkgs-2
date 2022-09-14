From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvirt: enable strictDeps
Date: Wed, 14 Sep 2022 13:19:13 +0000
Message-ID: <191086.rc970797825@nixpkgs.nixlore.dev>
In-Reply-To: <191086.patch.ff10b20c5dd0@nixpkgs.nixlore.dev>
References: <191086@nixpkgs.nixlore.dev> <191086.patch.ff10b20c5dd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191086#discussion_r970797825
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libvirt/default.nix b/pkgs/development/libraries/libvirt/default.nix
> @@ -134,6 +132,14 @@ stdenv.mkDerivation rec {
>      sed -i '/virnetsockettest/d' tests/meson.build
>      # delete only the first occurrence of this
>      sed -i '0,/qemuxml2argvtest/{/qemuxml2argvtest/d;}' tests/meson.build
> +
> +    ${concatMapStrings (exe: ''
> +      substituteInPlace meson.build \
> +        --replace "find_program('${exe}'" "find_program('${lib.getBin util-linux}/bin/${exe}'"
> +    '') [ "mount" "umount" "mkfs" ]}

```suggestion
    for bin in mount umount mkfs; do
      substituteInPlace meson.build \
        --replace "find_program('$bin'" "find_program('${lib.getBin util-linux}/bin/$bin'"
    done
```
