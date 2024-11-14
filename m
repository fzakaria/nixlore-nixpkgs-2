From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging requests] CrossOver
Date: Thu, 14 Nov 2024 08:30:07 +0000
Message-ID: <209545.c2475712192@nixpkgs.nixlore.dev>
In-Reply-To: <209545@nixpkgs.nixlore.dev>
References: <209545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209545#issuecomment-2475712192
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Just going to do a review here.

On 08.11.2024 12:35, liberodark wrote:
>
>Ok have rework a script for work without `steam-run`
>
>crossover.nix
>```nix
>{ lib
>, stdenv
>, fetchurl
>, dpkg
>, autoPatchelfHook
>, makeWrapper
>, pkgs
>, wrapGAppsHook
>, gobject-introspection
>, glibc_multi
>, gsettings-desktop-schemas
>}:
>
>let
>  gds = gsettings-desktop-schemas;
>  # Create LSB Release File
>  lsbRelease = pkgs.writeText &quot;lsb-release&quot; &#39;&#39;
>    DISTRIB_ID=nixos
>    DISTRIB_RELEASE=${pkgs.lib.version}
>    DISTRIB_CODENAME=nixos
>    DISTRIB_DESCRIPTION=&quot;NixOS&quot;
>  &#39;&#39;;

Not too keen on this. If this is only necessary for the sandbox, then I
can see why, but if it's being saved in $out, then I would be against
it.

>  # Remove Python Ads
>  pythonSetup = pkgs.writeText &quot;crossover-python-setup.py&quot; &#39;&#39;
>    import warnings
>    import locale
>    import os
>
>    # Skip Ads
>    warnings.filterwarnings(&quot;ignore&quot;, category=DeprecationWarning, module=&quot;fileupdate&quot;)
>    warnings.filterwarnings(&quot;ignore&quot;, category=DeprecationWarning, module=&quot;distversion&quot;)
>    warnings.filterwarnings(&quot;ignore&quot;, category=DeprecationWarning, module=&quot;multiprocessing.popen_fork&quot;)
>
>    # Local
>    try:
>        locale.setlocale(locale.LC_ALL, &quot;&quot;)
>    except:
>        locale.setlocale(locale.LC_ALL, &quot;C&quot;)
>  &#39;&#39;;

What is the purpose of this?

>
>  # Script for install crossover
>  setupScript = pkgs.writeScript &quot;setup-crossover.sh&quot; &#39;&#39;
>    #!${pkgs.bash}/bin/bash
>    set -e
>
>    mkdir -p &quot;$HOME/.cxoffice&quot;
>    mkdir -p &quot;$HOME/.local/share/cxoffice&quot;
>    mkdir -p &quot;$HOME/.local/share/applications/cxoffice&quot;
>    mkdir -p &quot;$HOME/.local/share/icons&quot;
>    mkdir -p &quot;$HOME/.cache/cxoffice&quot;
>
>    if [ ! -f &quot;$HOME/.local/share/cxoffice/crossover.conf&quot; ]; then
>      echo &quot;Création de crossover.conf...&quot;
>      cat &gt; &quot;$HOME/.local/share/cxoffice/crossover.conf&quot; &lt;&lt; EOF
>[CrossOver]
>autoinstall=true
>check_for_updates=false
>EOF
>    fi
>
>    chmod -R u+rw &quot;$HOME/.cxoffice&quot;
>    chmod -R u+rw &quot;$HOME/.local/share/cxoffice&quot;
>    chmod -R u+rw &quot;$HOME/.local/share/applications/cxoffice&quot;
>    chmod -R u+rw &quot;$HOME/.cache/cxoffice&quot;
>
>  &#39;&#39;;

This shouldn't be touching $HOME - sandbox or not. I would prefer for
something like a nixosModule/homeModule to handle this.

>in
>stdenv.mkDerivation rec {
>  pname = &quot;crossover&quot;;
>  version = &quot;22.0.1-1&quot;;
>
>  src = fetchurl {
>    url = &quot;https://media.codeweavers.com/pub/crossover/cxlinux/demo/crossover_${version}.deb&quot;;
>    sha256 = &quot;sha256-0wpM/4LCfjeZLgt0ECGdRuL3YPE0gQ/2otzUkJ9B/dY=&quot;;
>  };
>
>  nativeBuildInputs = [
>    dpkg
>    autoPatchelfHook
>    wrapGAppsHook
>    gobject-introspection
>    makeWrapper
>    pkgs.unzip
>  ];
>
>  buildInputs = [
>    # graphics
>    pkgs.gtk3
>    pkgs.gtkdialog
>    pkgs.vte
>    pkgs.libnotify
>    pkgs.shared-mime-info
>
>    # System
>    glibc_multi
>    pkgs.glibc.dev
>    pkgs.libxcrypt-legacy
>
>    # Audio
>    pkgs.alsa-lib
>    pkgs.alsa-plugins
>    pkgs.pulseaudio
>    pkgs.openal
>
>    # Multimedia
>    pkgs.gst_all_1.gstreamer
>    pkgs.gst_all_1.gst-plugins-base
>    pkgs.gst_all_1.gst-plugins-good
>    pkgs.gst_all_1.gst-plugins-ugly
>
>    # Network
>    pkgs.gnutls
>    pkgs.libgpg-error
>    pkgs.openldap
>    pkgs.openssl
>    pkgs.openssl.dev
>    pkgs.libpcap
>    pkgs.cacert
>
>    # Image
>    pkgs.libgphoto2
>    pkgs.sane-backends
>    pkgs.cups
>
>    # Other
>    pkgs.gmp
>    pkgs.libunwind
>    pkgs.ocl-icd
>    pkgs.vulkan-loader
>    pkgs.sqlite
>    pkgs.desktop-file-utils
>
>    # Python
>    (pkgs.python3.withPackages (p: with p; [
>      pygobject3
>      gst-python
>      dbus-python
>      pycairo
>      requests
>      urllib3
>    ]))
>  ];

You could use `buildInputs = with pkgs; []`, or specify the packages at
the top of the derivation. It's a lot of repetitive code to prepend
`pkgs.`. KISS.

>
>  runtimeDependencies = [
>    pkgs.vulkan-loader
>    pkgs.cups.lib
>    pkgs.openssl
>  ];

Same goes for this.

>
>  unpackCmd = &quot;dpkg -x $src source&quot;;
>
>  autoPatchelfIgnoreMissingDeps = [
>    &quot;libcapi20.so.3&quot;
>    &quot;libpcap.so.0.8&quot;
>  ];

Are we certain this doesn't affect Crossover?

>
>  preFixup = &#39;&#39;
>    gappsWrapperArgs+=(
>      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath buildInputs}
>      --prefix GST_PLUGIN_PATH : &quot;$GST_PLUGIN_SYSTEM_PATH_1_0&quot;
>      --prefix VK_LAYER_PATH : ${pkgs.vulkan-validation-layers}/share/vulkan/explicit_layer.d
>      --set OPENSSL_CONF &quot;${pkgs.openssl.out}/etc/ssl/openssl.cnf&quot;
>      --set SSL_CERT_FILE &quot;${pkgs.cacert}/etc/ssl/certs/ca-bundle.crt&quot;
>      --prefix PATH : ${lib.makeBinPath [ pkgs.openssl pkgs.desktop-file-utils ]}
>      --set PYTHONWARNINGS &quot;ignore&quot;
>      --set PYTHONSTARTUP &quot;${pythonSetup}&quot;
>      --set GSETTINGS_SCHEMA_DIR &quot;${gds}/share/gsettings-schemas/${gds.pname}-${gds.version}/glib-2.0/schemas&quot;
>      --set CXOFFICE_HOME &quot;$HOME/.cxoffice&quot;
>      --set XDG_DATA_HOME &quot;$HOME/.local/share&quot;
>      --set XDG_CACHE_HOME &quot;$HOME/.cache&quot;
       Setting XDG_* should not happen inside the sandbox, or any
       user-specific variable. This should be handled by a module.
>    )
>  &#39;&#39;;
>
>  installPhase = &#39;&#39;
>    runHook preInstall
>
>    mkdir -p $out/{bin,opt,usr,etc,libexec}
>    cp -r opt/* $out/opt/
>    cp -r usr/* $out/usr/
>
>    cp ${lsbRelease} $out/etc/lsb-release

This shouldn't be necessary.

>
>    install -Dm755 ${setupScript} $out/libexec/setup-crossover.sh
>
>    makeWrapper $out/opt/cxoffice/bin/crossover $out/bin/crossover \
>      --run &quot;$out/libexec/setup-crossover.sh&quot; \
>      --set LSB_RELEASE &quot;$out/etc/lsb-release&quot; \
>      &quot;&#39;&#39;${gappsWrapperArgs[@]}&quot;
>
>    chmod +x $out/opt/cxoffice/bin/*
>
>    runHook postInstall
>  &#39;&#39;;
>
>  meta = with lib; {
>    description = &quot;Run your Windows® apps on Linux&quot;;
>    homepage = &quot;https://www.codeweavers.com/crossover&quot;;
>    license = licenses.unfree;
>    maintainers = with maintainers; [ ];
>    platforms = [ &quot;x86_64-linux&quot; ];
>  };
>}
>```

That's all I can think of for now. It would be easier if it were a PR -
I'm not certain my MUA has formatted this correctly.

If you want, I could make a PR based on this, and add you to my fork?

Best wishes,
--
Dom Rodriguez
