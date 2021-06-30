From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.xfce4-panel-profiles: init at 1.0.13
Date: Wed, 30 Jun 2021 18:19:42 +0000
Message-ID: <128457.rc661711300@nixpkgs.nixlore.dev>
In-Reply-To: <128457.rc661041990@nixpkgs.nixlore.dev>
References: <128457@nixpkgs.nixlore.dev> <128457.rc661041990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128457#discussion_r661711300
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/xfce/applications/xfce4-panel-profiles/default.nix b/pkgs/desktops/xfce/applications/xfce4-panel-profiles/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  sha256 = "sha256-B3Q5d3KBN5m8wY82CIbIugJC8nNS+OcgKchn+TGrDhc=";
> +
> +  nativeBuildInputs = [ intltool gettext ];
> +  propagatedBuildInputs = [ pythonEnv ];
> +
> +  configurePhase = ''
> +    ./configure --prefix=$out
> +  '';

The script doesn't support all flags. Probably because the project is just a python script.

With `configureFlags = [ "--prefix=${placeholder "out"}" ];` build fails with:
```configuring
configure flags: --prefix=/nix/store/lnlhrk2kwsx5d96cxj1aqdmhh2vgdnsr-xfce4-panel-profiles-1.0.13 --bindir=/nix/store/lnlhrk2kwsx5d96cxj1aqdmhh2vgdnsr-xfce4-panel-profiles-1.0.13/bin --sbindir=/nix/store/lnlhrk2kwsx5d96cxj1aqdmhh2vgdnsr-xfce4-panel-profiles-1.0.13/sbin --includedir=/nix/store/c4bc8nsfib6pf081zzmj6zchgc9giqc6-xfce4-panel-profiles-1.0.13-dev/include --oldincludedir=/nix/store/c4bc8nsfib6pf081zzmj6zchgc9giqc6-xfce4-panel-profiles-1.0.13-dev/include --mandir=/nix/store/lnlhrk2kwsx5d96cxj1aqdmhh2vgdnsr-xfce4-panel-profiles-1.0.13/share/man --infodir=/nix/store/lnlhrk2kwsx5d96cxj1aqdmhh2vgdnsr-xfce4-panel-profiles-1.0.13/share/info --docdir=/nix/store/lnlhrk2kwsx5d96cxj1aqdmhh2vgdnsr-xfce4-panel-profiles-1.0.13/share/doc/xfce4-panel-profiles --libdir=/nix/store/lnlhrk2kwsx5d96cxj1aqdmhh2vgdnsr-xfce4-panel-profiles-1.0.13/lib --libexecdir=/nix/store/lnlhrk2kwsx5d96cxj1aqdmhh2vgdnsr-xfce4-panel-profiles-1.0.13/libexec --localedir=/nix/store/lnlhrk2kwsx5d96cxj1aqdmhh2vgdnsr-xfce4-panel-profiles-1.0.13/share/locale --enable-maintainer-mode --prefix=/nix/store/lnlhrk2kwsx5d96cxj1aqdmhh2vgdnsr-xfce4-panel-profiles-1.0.13
Unknown option --bindir=/nix/store/lnlhrk2kwsx5d96cxj1aqdmhh2vgdnsr-xfce4-panel-profiles-1.0.13/bin
Supported options are:
    --help                          print this help and exit
    --prefix=<path>                 specify installation prefix
        <path>/bin - will hold all executables
        default <path> is /usr/local
    --python=<python executable>    specify python version
        python or python3
        default <python executable> is python3
    --docdir=<path>    specify docdir
        default <path> is $PREFIX/share/doc/xfce4-panel-profiles
builder for '/nix/store/g8jkak2i29nmjmhhvk25nc96ds03sffn-xfce4-panel-profiles-1.0.13.drv' failed with exit code 1

```
