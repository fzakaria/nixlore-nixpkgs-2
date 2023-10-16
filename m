From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnucash: build and include documentation
Date: Mon, 16 Oct 2023 00:49:10 +0000
Message-ID: <260887.rc1359996468@nixpkgs.nixlore.dev>
In-Reply-To: <260887.rc1359945456@nixpkgs.nixlore.dev>
References: <260887@nixpkgs.nixlore.dev> <260887.rc1359945456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260887#discussion_r1359996468
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/gnucash/default.nix b/pkgs/applications/office/gnucash/default.nix
> @@ -97,12 +98,29 @@ stdenv.mkDerivation rec {
> [...]
> +    nativeBuildInputs = [ cmake ];
> +    buildInputs = [ libxml2 libxslt ];
> +  };
> +
>    preFixup = ''
>      gappsWrapperArgs+=(
> +      # documentation
> +      --prefix XDG_DATA_DIRS : ${finalAttrs.passthru.docs}/share

I think prefix is correct. It results in env as follows for me:

```console
$ strings /proc/$(pgrep gnucash)/environ | grep XDG_DATA_DIRS | tr : \\n
XDG_DATA_DIRS=/nix/store/csr1hndyx8p0mi61z6pp2ppi3fqd3sg2-gnucash-docs-5.4/share
/nix/store/w0n0lc2n5zdkrgw5glmzhygyfwcaqgxf-gnucash-5.4/share
/nix/store/n04wvmncnbg7griy4myhy1k19bj9m0yy-gsettings-desktop-schemas-44.0/share/gsettings-schemas/gsettings-desktop-schemas-44.0
/nix/store/5y5gmfp3pjr60rlsvrc1zk8pds14kzzv-gtk+3-3.24.38/share/gsettings-schemas/gtk+3-3.24.38
/nix/store/w0n0lc2n5zdkrgw5glmzhygyfwcaqgxf-gnucash-5.4/share/gsettings-schemas/gnucash-5.4
/nix/store/hq05zfryh5ck0ay38wna8aa0bp1c3bh8-desktops/share
/home/nevivurn/.nix-profile/share
/etc/profiles/per-user/nevivurn/share
/nix/var/nix/profiles/default/share
/run/current-system/sw/share
```

Which feels like it puts `gnucash-docs` in the correct position. It shouldn't break anything though, so tell me if you still think suffix is correct, I will change it.
