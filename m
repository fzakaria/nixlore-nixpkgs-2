From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] talloc: 2.3.3 -> 2.3.4
Date: Mon, 02 Jan 2023 13:13:44 +0000
Message-ID: <208726.c1368936680@nixpkgs.nixlore.dev>
In-Reply-To: <208726@nixpkgs.nixlore.dev>
References: <208726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208726#issuecomment-1368936680
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 I just nix-reviewed  this, and quite some packages are failing to build:

`nix-review pr 208726`:

log
```console
$ git -c fetch.prune=false fetch --no-tags --force https://github.com/NixOS/nixpkgs master:refs/nixpkgs-review/0 pull/208726/head:refs/nixpkgs-review/1
remote: Enumerating objects: 13, done.
remote: Counting objects: 100% (13/13), done.
remote: Compressing objects: 100% (6/6), done.
remote: Total 7 (delta 5), reused 1 (delta 0), pack-reused 0
Unpacking objects: 100% (7/7), 608 bytes | 304.00 KiB/s, done.
From https://github.com/NixOS/nixpkgs
   24486b71fa4..2487841947b  master                -> refs/nixpkgs-review/0
 + 5bfb5132763...51606963587 refs/pull/208726/head -> refs/nixpkgs-review/1  (forced update)
$ git worktree add /home/user/.cache/nixpkgs-review/pr-208726-10/nixpkgs 2487841947b09c7cba42ee58e0ba6852fe0b7af9
Preparing worktree (detached HEAD 2487841947b)
Updating files: 100% (33073/33073), done.
HEAD is now at 2487841947b lite-xl: 2.1.0 -> 2.1.1
$ nix-env --option system x86_64-linux -f /home/user/.cache/nixpkgs-review/pr-208726-10/nixpkgs -qaP --xml --out-path --show-trace
$ git merge --no-commit --no-ff 5160696358713db481ef7ba3bbe2978f99cf9140
Automatic merge went well; stopped before committing as requested
$ nix-env --option system x86_64-linux -f /home/user/.cache/nixpkgs-review/pr-208726-10/nixpkgs -qaP --xml --out-path --show-trace --meta
294 packages updated:
adapta-gtk-theme aerc afew airwave all-wrapped almanah alot appvm-unstable arcan-static-openal arcan-wrapped astroid autofs booster bottles bubblemail calls canon-cups-ufr2 cat9-wrapped ceph ceph ceph-client ceph-csi chatty check_zfs cheese cifs-utils cinnamon-common cinnamon-control-center cinnamon-gsettings-overrides cinnamon-screensaver clementine-unstable collectd corrscope diffoscope docker-machine-kvm docker-machine-kvm2 durden-wrapped eaglemode easysnap-unstable elementary-calendar elementary-greeter elementary-mail elementary-planner elementary-session-settings elementary-tasks elisa elisa empathy endeavour enum4linux enum4linux-ng evolution evolution-data-server evolution-data-server evolution-ews evolution-with-plugins exact-audio-copy far2l ffmpeg-full ffmpeg-full folks freeradius geary gfbgraph gnome-applets gnome-boxes gnome-browser-connector gnome-browser-connector gnome-calendar gnome-contacts gnome-control-center gnome-flashback gnome-gsettings-overrides gnome-initial-setup gnome-music gnome-notes gnome-online-accounts gnome-online-miners gnome-panel gnome-photos gnome-recipes gnome-session gnome-shell gnome-shell-extension-EasyScreenCast gnome-shell-extension-gsconnect gnome-shell-extension-system-monitor-unstable gnome-terminal gnome-tweaks grilo-plugins guestfs-tools gvfs gvfs gvm-libs handbrake haruna heroic i3status-rust imagination jellyfin jellyfin-ffmpeg kaffeine kdenetwork-filesharing kdenlive kdenlive kio-extras kodi kodi kodi kodi kodi kodi kodi kodi-a4ksubtitles kodi-archive_tool kodi-iagl kodi-inputstream-adaptive kodi-inputstream-ffmpegdirect kodi-inputstream-rtmp kodi-invidious kodi-kodi-libretro-genplus kodi-kodi-libretro-mgba kodi-kodi-libretro-snes9x kodi-libretro kodi-netflix kodi-peripheral.joystick kodi-peripheral.steamcontroller kodi-platform kodi-pvr-hdhomerun kodi-pvr-hts kodi-pvr-iptvsimple kodi-vfs.libarchive kodi-vfs.sftp kodi-visualization-waveform kphotoalbum ldb libgdata libguestfs libguestfs libosmocore libvirt libvirt-glib libvlc libzapojit lieer lieer liquidsoap looking-glass-obs-B5.0.1 lutris lutris mailnag manim media-downloader megaglest megasync meli-alpha MIDIVisualizer minikube minishift minitube mojave-gtk-theme mpd muchsync mujmap nemo nemo-fileroller nemo-python nemo-with-extensions neomutt notifymuch notmuch notmuch-addrlookup notmuch-mailmover obs-gstreamer obs-hyperion obs-input-overlay obs-move-transition obs-multi-rtmp obs-ndi obs-nvfbc obs-pipewire-audio-capture obs-source-record-unstable obs-studio obs-vkcapture ocaml-libvirt olive-editor partitionmanager perl5.34.1-Sys-Virt perl5.36.0-Sys-Virt phonon-backend-vlc phosh phosh-mobile-settings php-smbclient php-smbclient php-smbclient pipelight pipeworld-wrapped playonlinux printrun prio-wrapped proot pympress python3.10-django-scim2 python3.10-dm-sonnet python3.10-guestfs python3.10-libvirt python3.10-moderngl_window python3.10-notmuch python3.10-notmuch2 python3.10-py-libzfs python3.10-pydub python3.10-pyglet python3.10-pysmbc python3.10-python-vlc python3.10-pytmx python3.10-tensorflow-datasets python3.9-django-scim2 python3.9-dm-sonnet python3.9-guestfs python3.9-libvirt python3.9-moderngl_window python3.9-notmuch python3.9-notmuch2 python3.9-py-libzfs python3.9-pydub python3.9-pyglet python3.9-pysmbc python3.9-python-vlc python3.9-pytmx python3.9-tensorflow-datasets q4wine qemu rabbitvcs reaper restream rmount roon-server ruby2.7.6-ruby-libvirt ruby3.0.4-ruby-libvirt ruby3.1.2-ruby-libvirt samba samba sanoid smbnetfs soundkonverter sssd strawberry sunshine switchboard-plug-onlineaccounts switchboard-with-plugs system-config-printer talloc (2.3.3 → 2.3.4) tevent totem vagrant video-trimmer vimix-gtk-themes virt-manager virt-manager virt-manager-qt virt-manager-qt virt-top virt-viewer vlc webcamoid whitesur-gtk-theme wine wine wine wine wine wine-wayland wine-wayland wine-wayland wine-wow wine-wow wine-wow wine-wow wine-wow-wayland wine64 wine64 wine64 wine64 wine64-wayland wingpanel-applications-menu wingpanel-indicator-datetime wingpanel-with-indicators wlrobs-unstable wtwitch xarcan-unstable xmonad-log-applet-gnomeflashback-unstable zfs-user zfs-user zfstools zpool-auto-expand-partitions

$ nix --experimental-features nix-command build --no-link --keep-going --option build-use-sandbox relaxed -f /home/user/.cache/nixpkgs-review/pr-208726-10/build.nix
error: builder for '/nix/store/k9r14fqjcxa479vzhc9swfsczvl22wp6-Install_NDI_SDK_v5_Linux.tar.gz.drv' failed with exit code 1;
       last 10 log lines:
       >
       >   https://ndi.tv/sdk/
       >
       > Once you have downloaded the file, please use the following command and
       > re-run the installation:
       >
       >   $ nix-prefetch-url file://$PWD/Install_NDI_SDK_v5_Linux.tar.gz
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/k9r14fqjcxa479vzhc9swfsczvl22wp6-Install_NDI_SDK_v5_Linux.tar.gz.drv'.
error: 1 dependencies of derivation '/nix/store/bk9fayfjbqzc91d3whgknhadh7cildx3-ndi-5.5.2.drv' failed to build
error: builder for '/nix/store/w7cv6bwb04pkn9bmd9b0xbfx3wkm44rj-vstsdk368_08_11_2017_build_121.zip.drv' failed with exit code 1;
       last 10 log lines:
       > ***
       > Unfortunately, we cannot download file vstsdk368_08_11_2017_build_121.zip automatically.
       > Please go to http://www.steinberg.net/en/company/developers.html to download it yourself, and add it to the Nix store
       > using either
       >   nix-store --add-fixed sha256 vstsdk368_08_11_2017_build_121.zip
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/vstsdk368_08_11_2017_build_121.zip
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/w7cv6bwb04pkn9bmd9b0xbfx3wkm44rj-vstsdk368_08_11_2017_build_121.zip.drv'.
error: 1 dependencies of derivation '/nix/store/ag0wybidf1lpl242ivbz6hd6yq619g1c-vstsdk368_08_11_2017_build_121.drv' failed to build
error: builder for '/nix/store/s41rw6pac47g4qh91ygrh5m4wbvgl6m3-ffmpeg-full-4.4.2.drv' failed with exit code 2;
       last 10 log lines:
       > @@ -7,4 +7,4 @@
       >  pts seen nr: 15
       >  pts seen: 0,1,2,3,4,5,6,7,8,9,10,11,12,13,14
       >  overflow without packet dropping: ok
       > -overflow with packet dropping: ok
       > +overflow with packet dropping: fail
       > Test fifo-muxer-tst failed. Look at tests/data/fate/fifo-muxer-tst.err for details.
       > make: *** [tests/Makefile:255: fate-fifo-muxer-tst] Error 190
       > make: *** Waiting for unfinished jobs....
       > TEST    filter-pan-downmix1
       For full logs, run 'nix log /nix/store/s41rw6pac47g4qh91ygrh5m4wbvgl6m3-ffmpeg-full-4.4.2.drv'.
error: 1 dependencies of derivation '/nix/store/rhy0wxb37hj2l5mcm1adp8672ikpwlri-MIDIVisualizer-6.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0qkw8cbrdxvdkfjhqax4vv016y3n9yjn-corrscope-0.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qlw3f7qnya3rscqs2bngqv6a409krvym-haruna-0.9.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/zxyrn9sbqjl8xj6hpxd3mz24089gz6zj-imagination-3.6.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5gbirjvp8qaw6hwkfsijl40p0870xcq0-kdenlive-22.12.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/apzrdga0ib7ncmb5vxa8ymayws86x4h5-liquidsoap-2.1.3.drv' failed to build
error: 1 dependencies of derivation '/nix/store/46cjzzba84mchzji6gcibhykm9132gdf-media-downloader-2.7.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5dy3c5yvfbx4mw7lqfflzr0hzn112b38-megasync-4.6.7.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/7x1fhiddmdvsaqw7qrm18xyb8594711h-olive-editor-0.1.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ss5nzvp6kbv30ad9w574n4j56n0wmh7a-python3.10-pydub-0.25.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4j7gpyb7f3hfjgjnafr13jx393av5xas-python3.10-pyglet-1.5.27.drv' failed to build
error: 1 dependencies of derivation '/nix/store/dnm03v2hvbax0yp8bdq5amaj9dkb2qbs-python3.9-pydub-0.25.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/z91vrb1i09a988kin6yqpf0h9w0dqsj9-python3.9-pyglet-1.5.27.drv' failed to build
error: 1 dependencies of derivation '/nix/store/22qkhvgwvv61si9m79lyx6nm6j7wf75n-restream-1.2.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/f2ypsbmhbnsw79gcas3pgxa0b7j9vh15-soundkonverter-3.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gzihw7yz8qiar43qbw4yg1l29ja8345c-sunshine-0.16.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ysvhw3dcxq14bl4kg08bd3bv9wv7v0z4-video-trimmer-0.8.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/gmbmhn9dwn58bpld18acf6qcgf01q2yy-webcamoid-9.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pd8rx5nlsamj18wkgdryr89lm61vidl3-printrun-2.0.0rc5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/0axcvncwspinzawkha737vkf1bzd566b-python3.10-moderngl_window-2.4.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1z74q0j6djgkcvccph9hwcmpywca0fy1-python3.10-pytmx-3.31.drv' failed to build
error: 1 dependencies of derivation '/nix/store/hii5sbj5y1iq567y5sgba1z2rbrfg6wk-python3.9-moderngl_window-2.4.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x9mlxqpw3hv6m55mjlb0xrqihx304gbh-python3.9-pytmx-3.31.drv' failed to build
error: 2 dependencies of derivation '/nix/store/p9n1bwpkb71s4iz7rnr0f58f8fdnrjfp-manim-0.16.0.post0.drv' failed to build
error: builder for '/nix/store/xm3z6z1qvq6x8ddvs1g837i1a3k1wrb5-python3.10-django-scim2-0.17.3.drv' failed with exit code 1;
       last 10 log lines:
       > removing build/bdist.linux-x86_64/wheel
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./django_scim2-0.17.3-py3-none-any.whl
       > Requirement already satisfied: scim2-filter-parser>=0.3.5 in /nix/store/i0ll8q3ckq8xfxvvsfw7lh3axi1ggsyw-python3.10-scim2-filter-parser-0.4.0/lib/python3.10/site-packages (from django-scim2==0.17.3) (0.4.0)
       > ERROR: Could not find a version that satisfies the requirement python-dateutil>=2.7.3 (from django-scim2) (from versions: none)
       > ERROR: No matching distribution found for python-dateutil>=2.7.3
       > 
       For full logs, run 'nix log /nix/store/xm3z6z1qvq6x8ddvs1g837i1a3k1wrb5-python3.10-django-scim2-0.17.3.drv'.
error: builder for '/nix/store/6krfa5qx0bfk4969rlhh7kp4yh7bm73k-python3.9-django-scim2-0.17.3.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing setuptoolsBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./django_scim2-0.17.3-py3-none-any.whl
       > Requirement already satisfied: scim2-filter-parser>=0.3.5 in /nix/store/5a6lb4ahl9jlfwv833kgld58yzp91cr9-python3.9-scim2-filter-parser-0.4.0/lib/python3.9/site-packages (from django-scim2==0.17.3) (0.4.0)
       > Requirement already satisfied: Django>=2.2 in /nix/store/x51lc6kwcii48ac42ja91q9pxq60bqn0-python3.9-django-3.2.16/lib/python3.9/site-packages (from django-scim2==0.17.3) (3.2.16)
       > ERROR: Could not find a version that satisfies the requirement python-dateutil>=2.7.3 (from django-scim2) (from versions: none)
       > ERROR: No matching distribution found for python-dateutil>=2.7.3
       > 
       For full logs, run 'nix log /nix/store/6krfa5qx0bfk4969rlhh7kp4yh7bm73k-python3.9-django-scim2-0.17.3.drv'.
error: 1 dependencies of derivation '/nix/store/qkv0c5xm1f8p0x982hh65lpv126v3qha-arcan-static-openal-0.6.2.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/53k8qjngdg5g56k9ilhvy6in8g50algw-obs-studio-28.1.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c1s1n8fs7932pypjfi2pv3s7ywmz21dn-all-wrapped.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w4xp4zbcw7x7np4jbjsf2ldgvbijxahf-arcan-wrapped.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3z9zn9s1bixv0qfl0zarkavn4l304qly-cat9-wrapped.drv' failed to build
error: 1 dependencies of derivation '/nix/store/c8fdyrqlwm6x1rkyq1q2y2ppay7dhksv-durden-wrapped.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mhmz93isvgl3h3bvd1rp8gll2p69ldli-looking-glass-obs-B5.0.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6ygf85yl4840falk0rd8dgayjl8qxfwd-obs-gstreamer-0.3.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/yzbp4214dkl2x1h9rl0l176ilja33bln-obs-input-overlay-5.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bskd9d4yf1p8kp456w8ir0xkylgmsfig-obs-move-transition-2.7.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/igxzhkw6bkfkafzx1zr6fhnkmsqixl5w-obs-multi-rtmp-0.2.8.1-OBS28.drv' failed to build
error: 2 dependencies of derivation '/nix/store/g7jy0c2db775cbq0srd2c7hmj163zqwa-obs-ndi-4.10.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i25vj2i8kf8jji3zrycwr6x0d2rrjzcq-obs-nvfbc-0.0.7.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mmv8xkwa1gdfy9h8bbc58malwv5v8ns6-obs-pipewire-audio-capture-1.0.5.drv' failed to build
error: 1 dependencies of derivation '/nix/store/9cv4pssqc8n7ydvayrszhb4pbjhvsc1s-obs-source-record-unstable-2022-11-10.drv' failed to build
error: 1 dependencies of derivation '/nix/store/8hii4z2ifb4x6ka9hn78b8fxnh6xfahr-obs-vkcapture-1.2.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5qxw5p91w97zlkrzbwix3p8jllc4132b-pipeworld-wrapped.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x6dnhg2c9q9sq3ckg2cf1ca79a0yp77n-prio-wrapped.drv' failed to build
error: 1 dependencies of derivation '/nix/store/b4kswr118yvij1zr13b5rqxq9lgb38iq-wlrobs-unstable-2022-10-06.drv' failed to build
error: 1 dependencies of derivation '/nix/store/sd4hls79yrrqigsl1lsvida5y2wp8cas-xarcan-unstable-2022-06-14.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fww2v5s57q0mj55sq19s9c8yviw6hgh6-python3.9-tensorflow-datasets-4.6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x6nr054jcq4x4h8qgk4i2yxpgc8c9gpv-python3.9-dm-sonnet-2.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6b8glf4dw4p0zxf4ya2gyk8rgqcy9295-python3.10-tensorflow-datasets-4.6.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5v7yka67snhfpwp7b3h4cmijn1r9jnhb-python3.10-dm-sonnet-2.0.0.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i9xjv30fn3c2a2gi51j7ynp0y2r21i2c-airwave-1.3.3.drv' failed to build
error: 52 dependencies of derivation '/nix/store/h7rgnpnijsgq2h682h9rwv1fbbwxxf0c-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/jf9z753k57fk2a30as60841gxp8xbw3s-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/208726

16 packages marked as broken and skipped:
chrome-gnome-shell elementary-planner elisa gmailieer gnome2.gvfs kdenlive kodiGBM kodiPlain kodiPlainWayland mailnagWithPlugins obs-studio-plugins.obs-hyperion pantheon.elementary-tasks virtmanager virtmanager-qt wineWayland xmonad_log_applet

52 packages failed to build:
MIDIVisualizer airwave arcanPackages.all-wrapped arcanPackages.arcan arcanPackages.arcan-wrapped arcanPackages.cat9-wrapped arcanPackages.durden-wrapped arcanPackages.ffmpeg arcanPackages.pipeworld-wrapped arcanPackages.prio-wrapped arcanPackages.xarcan corrscope haruna imagination libsForQt5.kdenlive libsForQt5.soundkonverter liquidsoap manim media-downloader megasync obs-studio obs-studio-plugins.input-overlay obs-studio-plugins.looking-glass-obs obs-studio-plugins.obs-gstreamer obs-studio-plugins.obs-move-transition obs-studio-plugins.obs-multi-rtmp obs-studio-plugins.obs-ndi obs-studio-plugins.obs-nvfbc obs-studio-plugins.obs-pipewire-audio-capture obs-studio-plugins.obs-source-record obs-studio-plugins.obs-vkcapture obs-studio-plugins.wlrobs olive-editor printrun python310Packages.django-scim2 python310Packages.dm-sonnet python310Packages.moderngl-window python310Packages.pydub python310Packages.pyglet python310Packages.pytmx python310Packages.tensorflow-datasets python39Packages.django-scim2 python39Packages.dm-sonnet python39Packages.moderngl-window python39Packages.pydub python39Packages.pyglet python39Packages.pytmx python39Packages.tensorflow-datasets restream sunshine video-trimmer webcamoid

220 packages built:
adapta-gtk-theme aerc afew almanah alot appvm astroid autofs5 booster bottles bubblemail calls canon-cups-ufr2 ceph ceph-client ceph-csi chatty check_zfs cifs-utils cinnamon.cinnamon-common cinnamon.cinnamon-control-center cinnamon.cinnamon-gsettings-overrides cinnamon.cinnamon-screensaver cinnamon.nemo cinnamon.nemo-fileroller cinnamon.nemo-python cinnamon.nemo-with-extensions clementine collectd diffoscope docker-machine-kvm docker-machine-kvm2 eaglemode easysnap empathy endeavour enum4linux enum4linux-ng evolution evolution-data-server evolution-data-server-gtk4 evolution-ews evolutionWithPlugins exactaudiocopy far2l ffmpeg_5-full folks freeradius gfbgraph gnome-browser-connector gnome-online-accounts gnome-photos gnome-recipes gnome.cheese gnome.geary gnome.gnome-applets gnome.gnome-boxes gnome.gnome-calendar gnome.gnome-contacts gnome.gnome-control-center gnome.gnome-flashback gnome.gnome-initial-setup gnome.gnome-music gnome.gnome-notes gnome.gnome-online-miners gnome.gnome-panel gnome.gnome-session gnome.gnome-shell gnome.gnome-terminal gnome.gnome-tweaks gnome.gvfs gnome.nixos-gsettings-overrides gnome.totem gnomeExtensions.easyScreenCast gnomeExtensions.gsconnect gnomeExtensions.system-monitor grilo-plugins guestfs-tools gvm-libs handbrake heroic i3status-rust jellyfin jellyfin-ffmpeg kaffeine kodi kodi-gbm kodi-wayland kodiPackages.a4ksubtitles kodiPackages.archive_tool kodiPackages.iagl kodiPackages.inputstream-adaptive kodiPackages.inputstream-ffmpegdirect kodiPackages.inputstream-rtmp kodiPackages.invidious kodiPackages.joystick kodiPackages.kodi-platform kodiPackages.libretro kodiPackages.libretro-genplus kodiPackages.libretro-mgba kodiPackages.libretro-snes9x kodiPackages.netflix kodiPackages.pvr-hdhomerun kodiPackages.pvr-hts kodiPackages.pvr-iptvsimple kodiPackages.steam-controller kodiPackages.vfs-libarchive kodiPackages.vfs-sftp kodiPackages.visualization-waveform kphotoalbum ldb libceph libgdata libguestfs libguestfs-with-appliance libosmocore libsForQt5.elisa libsForQt5.kdenetwork-filesharing libsForQt5.kio-extras libsForQt5.phonon-backend-vlc libvirt libvirt-glib libvlc libzapojit lieer lutris lutris-free megaglest meli minikube minishift minitube mojave-gtk-theme mpd muchsync mujmap neomutt notifymuch notmuch notmuch-addrlookup notmuch-mailmover ocamlPackages.ocaml_libvirt pantheon.elementary-calendar pantheon.elementary-greeter pantheon.elementary-mail pantheon.elementary-session-settings pantheon.switchboard-plug-onlineaccounts pantheon.switchboard-with-plugs pantheon.wingpanel-applications-menu pantheon.wingpanel-indicator-datetime pantheon.wingpanel-with-indicators partition-manager perl534Packages.SysVirt perl536Packages.SysVirt phosh phosh-mobile-settings php80Extensions.smbclient php81Extensions.smbclient php82Extensions.smbclient pipelight playonlinux proot pympress python310Packages.guestfs python310Packages.libvirt python310Packages.notmuch python310Packages.notmuch2 python310Packages.py-libzfs python310Packages.pysmbc python310Packages.python-vlc python39Packages.guestfs python39Packages.libvirt python39Packages.notmuch python39Packages.notmuch2 python39Packages.py-libzfs python39Packages.pysmbc python39Packages.python-vlc q4wine qemu_full rabbitvcs reaper rmount roon-server rubyPackages.ruby-libvirt rubyPackages_3_0.ruby-libvirt rubyPackages_3_1.ruby-libvirt samba samba4Full sanoid smbnetfs sssd strawberry system-config-printer talloc tevent vagrant vimix-gtk-themes virt-manager virt-manager-qt virt-top virt-viewer vlc whitesur-gtk-theme wine wine-staging wine-wayland wine64 wine64Packages.stagingFull wine64Packages.unstableFull wine64Packages.waylandFull winePackages.unstableFull wineWowPackages.full wineWowPackages.stagingFull wineWowPackages.unstableFull wineWowPackages.waylandFull wtwitch zfs zfsUnstable zfstools zpool-auto-expand-partitions

error: build log of '/nix/store/rhy0wxb37hj2l5mcm1adp8672ikpwlri-MIDIVisualizer-6.5.drv' is not available
error: build log of '/nix/store/7rq5rayxzckg7pd9s2s8ci2glb3hrxar-MIDIVisualizer-6.5' is not available
error: build log of '/nix/store/i9xjv30fn3c2a2gi51j7ynp0y2r21i2c-airwave-1.3.3.drv' is not available
error: build log of '/nix/store/pp1wkbim5k3jdnkg9k5f1ix2vc0r7kn3-airwave-1.3.3' is not available
error: build log of '/nix/store/c1s1n8fs7932pypjfi2pv3s7ywmz21dn-all-wrapped.drv' is not available
error: build log of '/nix/store/845cvzyanz38716dd971amg8xnrhhrsr-all-wrapped' is not available
error: build log of '/nix/store/qkv0c5xm1f8p0x982hh65lpv126v3qha-arcan-static-openal-0.6.2.1.drv' is not available
error: build log of '/nix/store/jgrr4z2cidgvqkn5bcs9b9lxsl34kzvn-arcan-static-openal-0.6.2.1' is not available
error: build log of '/nix/store/w4xp4zbcw7x7np4jbjsf2ldgvbijxahf-arcan-wrapped.drv' is not available
error: build log of '/nix/store/c8gxq8h52z5af0x06m4xf7in0sbblvm9-arcan-wrapped' is not available
error: build log of '/nix/store/3z9zn9s1bixv0qfl0zarkavn4l304qly-cat9-wrapped.drv' is not available
error: build log of '/nix/store/1v0akv0plycchz4fcrbl17vaz8k8dfcp-cat9-wrapped' is not available
error: build log of '/nix/store/c8fdyrqlwm6x1rkyq1q2y2ppay7dhksv-durden-wrapped.drv' is not available
error: build log of '/nix/store/8q8s5z5ncmldg72i7647sj8y5da2mh40-durden-wrapped' is not available
error: build log of '/nix/store/5qxw5p91w97zlkrzbwix3p8jllc4132b-pipeworld-wrapped.drv' is not available
error: build log of '/nix/store/fq7pijnkyii17qsp4wysg75d414baf0j-pipeworld-wrapped' is not available
error: build log of '/nix/store/x6dnhg2c9q9sq3ckg2cf1ca79a0yp77n-prio-wrapped.drv' is not available
error: build log of '/nix/store/ahfzd3iw9v3m004ndhmifzmqy4ih1m0l-prio-wrapped' is not available
error: build log of '/nix/store/sd4hls79yrrqigsl1lsvida5y2wp8cas-xarcan-unstable-2022-06-14.drv' is not available
error: build log of '/nix/store/ni3dv2nj1j6x7bkf7vjlnl1b6x2v42c3-xarcan-unstable-2022-06-14' is not available
error: build log of '/nix/store/0qkw8cbrdxvdkfjhqax4vv016y3n9yjn-corrscope-0.8.0.drv' is not available
error: build log of '/nix/store/lfj54g10qa7q5i31ylkqm0hxf042vfdb-corrscope-0.8.0' is not available
error: build log of '/nix/store/qlw3f7qnya3rscqs2bngqv6a409krvym-haruna-0.9.3.drv' is not available
error: build log of '/nix/store/bid8xwnqyj9jc4nbi4fw0hkylk4b5q6z-haruna-0.9.3' is not available
error: build log of '/nix/store/zxyrn9sbqjl8xj6hpxd3mz24089gz6zj-imagination-3.6.drv' is not available
error: build log of '/nix/store/c90xpdwj4dhri5mazcz2sq27ygi4iqw5-imagination-3.6' is not available
error: build log of '/nix/store/5gbirjvp8qaw6hwkfsijl40p0870xcq0-kdenlive-22.12.0.drv' is not available
error: build log of '/nix/store/d75qaawlpyfd5cv5nbjzcsccrx8an9x2-kdenlive-22.12.0' is not available
error: build log of '/nix/store/f2ypsbmhbnsw79gcas3pgxa0b7j9vh15-soundkonverter-3.0.1.drv' is not available
error: build log of '/nix/store/5w6hi7l7b4ikrfp3vcg04yc2dlf7zfx8-soundkonverter-3.0.1' is not available
error: build log of '/nix/store/apzrdga0ib7ncmb5vxa8ymayws86x4h5-liquidsoap-2.1.3.drv' is not available
error: build log of '/nix/store/izmw465fq9rjgxawyaj16qhlzr1zyrkw-liquidsoap-2.1.3' is not available
error: build log of '/nix/store/p9n1bwpkb71s4iz7rnr0f58f8fdnrjfp-manim-0.16.0.post0.drv' is not available
error: build log of '/nix/store/4pw2jc6m4xxzghc5za5axhciczwgjvji-manim-0.16.0.post0' is not available
error: build log of '/nix/store/46cjzzba84mchzji6gcibhykm9132gdf-media-downloader-2.7.0.drv' is not available
error: build log of '/nix/store/qlb6qx41wadarpwknr5hblq1h7vhhd4b-media-downloader-2.7.0' is not available
error: build log of '/nix/store/5dy3c5yvfbx4mw7lqfflzr0hzn112b38-megasync-4.6.7.0.drv' is not available
error: build log of '/nix/store/zsrpn6y7vri55avnj5fzcmqsbz675n88-megasync-4.6.7.0' is not available
error: build log of '/nix/store/53k8qjngdg5g56k9ilhvy6in8g50algw-obs-studio-28.1.2.drv' is not available
error: build log of '/nix/store/smvw2175m9jxg0hqdfb7pmw4wrj2f5h8-obs-studio-28.1.2' is not available
error: build log of '/nix/store/yzbp4214dkl2x1h9rl0l176ilja33bln-obs-input-overlay-5.0.0.drv' is not available
error: build log of '/nix/store/r4s4h4s450g5chz07gn3yc31v3hf2257-obs-input-overlay-5.0.0' is not available
error: build log of '/nix/store/mhmz93isvgl3h3bvd1rp8gll2p69ldli-looking-glass-obs-B5.0.1.drv' is not available
error: build log of '/nix/store/3l7dr5frkdq6804bb4mrjkss0yswqa1h-looking-glass-obs-B5.0.1' is not available
error: build log of '/nix/store/6ygf85yl4840falk0rd8dgayjl8qxfwd-obs-gstreamer-0.3.5.drv' is not available
error: build log of '/nix/store/1c5az07wngywpp1zbylxrkvr9nk5f6i2-obs-gstreamer-0.3.5' is not available
error: build log of '/nix/store/bskd9d4yf1p8kp456w8ir0xkylgmsfig-obs-move-transition-2.7.1.drv' is not available
error: build log of '/nix/store/318ddancvx8r1w7w1q467g344d7z2l22-obs-move-transition-2.7.1' is not available
error: build log of '/nix/store/igxzhkw6bkfkafzx1zr6fhnkmsqixl5w-obs-multi-rtmp-0.2.8.1-OBS28.drv' is not available
error: build log of '/nix/store/80d1b2ixz16fyajy739pfglzgcy6v6z6-obs-multi-rtmp-0.2.8.1-OBS28' is not available
error: build log of '/nix/store/g7jy0c2db775cbq0srd2c7hmj163zqwa-obs-ndi-4.10.0.drv' is not available
error: build log of '/nix/store/da1mgjgszirmf7nqilz6cd4cg9a4cpbr-obs-ndi-4.10.0' is not available
error: build log of '/nix/store/i25vj2i8kf8jji3zrycwr6x0d2rrjzcq-obs-nvfbc-0.0.7.drv' is not available
error: build log of '/nix/store/x5rwr8za79xva8yncl9xk7drrcr9kklq-obs-nvfbc-0.0.7' is not available
error: build log of '/nix/store/mmv8xkwa1gdfy9h8bbc58malwv5v8ns6-obs-pipewire-audio-capture-1.0.5.drv' is not available
error: build log of '/nix/store/3aarhz8qgc6c9i8whcysn01ajjzbqhsg-obs-pipewire-audio-capture-1.0.5' is not available
error: build log of '/nix/store/9cv4pssqc8n7ydvayrszhb4pbjhvsc1s-obs-source-record-unstable-2022-11-10.drv' is not available
error: build log of '/nix/store/526q75bkx2cifhshap41nmd3ga913055-obs-source-record-unstable-2022-11-10' is not available
error: build log of '/nix/store/8hii4z2ifb4x6ka9hn78b8fxnh6xfahr-obs-vkcapture-1.2.2.drv' is not available
error: build log of '/nix/store/84xmil3vcaiqjq84k1ixmc9pykhx82fy-obs-vkcapture-1.2.2' is not available
error: build log of '/nix/store/b4kswr118yvij1zr13b5rqxq9lgb38iq-wlrobs-unstable-2022-10-06.drv' is not available
error: build log of '/nix/store/3w3l6xiwfis44hfw368gvak806d5mq87-wlrobs-unstable-2022-10-06' is not available
error: build log of '/nix/store/7x1fhiddmdvsaqw7qrm18xyb8594711h-olive-editor-0.1.2.drv' is not available
error: build log of '/nix/store/zl815mpwk74w64h4fsjjs6x5l14rk7b6-olive-editor-0.1.2' is not available
error: build log of '/nix/store/pd8rx5nlsamj18wkgdryr89lm61vidl3-printrun-2.0.0rc5.drv' is not available
error: build log of '/nix/store/fnin0gvxr5f19pnr0g5s5yls70avm6ib-printrun-2.0.0rc5' is not available
error: build log of '/nix/store/5v7yka67snhfpwp7b3h4cmijn1r9jnhb-python3.10-dm-sonnet-2.0.0.drv' is not available
error: build log of '/nix/store/qqk0nm8msw6jjj548aihhwydckx87mqr-python3.10-dm-sonnet-2.0.0' is not available
error: build log of '/nix/store/0axcvncwspinzawkha737vkf1bzd566b-python3.10-moderngl_window-2.4.1.drv' is not available
error: build log of '/nix/store/dj0xmg98igjd7sx2d51wmnxpq02xl5ny-python3.10-moderngl_window-2.4.1' is not available
error: build log of '/nix/store/ss5nzvp6kbv30ad9w574n4j56n0wmh7a-python3.10-pydub-0.25.1.drv' is not available
error: build log of '/nix/store/jwwvqwvrw9c6v06zsxi52kjkwd3bpwls-python3.10-pydub-0.25.1' is not available
error: build log of '/nix/store/4j7gpyb7f3hfjgjnafr13jx393av5xas-python3.10-pyglet-1.5.27.drv' is not available
error: build log of '/nix/store/931xxh15584cxwsrd6q6k66kp1cmdxk9-python3.10-pyglet-1.5.27' is not available
error: build log of '/nix/store/1z74q0j6djgkcvccph9hwcmpywca0fy1-python3.10-pytmx-3.31.drv' is not available
error: build log of '/nix/store/pnk2i3bihc1gdwnp2iw53z3fa4pqgzfw-python3.10-pytmx-3.31' is not available
error: build log of '/nix/store/6b8glf4dw4p0zxf4ya2gyk8rgqcy9295-python3.10-tensorflow-datasets-4.6.0.drv' is not available
error: build log of '/nix/store/rwahpnrcqh10qja26js24dapfx1wxb5k-python3.10-tensorflow-datasets-4.6.0' is not available
error: build log of '/nix/store/x6nr054jcq4x4h8qgk4i2yxpgc8c9gpv-python3.9-dm-sonnet-2.0.0.drv' is not available
error: build log of '/nix/store/64dml74lqmzwnawvk8987rb534z24ddn-python3.9-dm-sonnet-2.0.0' is not available
error: build log of '/nix/store/hii5sbj5y1iq567y5sgba1z2rbrfg6wk-python3.9-moderngl_window-2.4.1.drv' is not available
error: build log of '/nix/store/g63zgc8189inwirajz7spcd7xmjhgjjk-python3.9-moderngl_window-2.4.1' is not available
error: build log of '/nix/store/dnm03v2hvbax0yp8bdq5amaj9dkb2qbs-python3.9-pydub-0.25.1.drv' is not available
error: build log of '/nix/store/2ikrh0awyxkq3p7bkvjrv39iamn32inv-python3.9-pydub-0.25.1' is not available
error: build log of '/nix/store/z91vrb1i09a988kin6yqpf0h9w0dqsj9-python3.9-pyglet-1.5.27.drv' is not available
error: build log of '/nix/store/n015hzdc7pqdr61fi9x97494h32q4r4h-python3.9-pyglet-1.5.27' is not available
error: build log of '/nix/store/x9mlxqpw3hv6m55mjlb0xrqihx304gbh-python3.9-pytmx-3.31.drv' is not available
error: build log of '/nix/store/m3hfvj3x9kpp46zlaqhp8rnk8aqqd60x-python3.9-pytmx-3.31' is not available
error: build log of '/nix/store/fww2v5s57q0mj55sq19s9c8yviw6hgh6-python3.9-tensorflow-datasets-4.6.0.drv' is not available
error: build log of '/nix/store/vc5mmiq2f7z84asnr1ckd8jgd1pid680-python3.9-tensorflow-datasets-4.6.0' is not available
error: build log of '/nix/store/22qkhvgwvv61si9m79lyx6nm6j7wf75n-restream-1.2.0.drv' is not available
error: build log of '/nix/store/2jrgndb63czzx4lzpvz42mz5mzlh4858-restream-1.2.0' is not available
error: build log of '/nix/store/gzihw7yz8qiar43qbw4yg1l29ja8345c-sunshine-0.16.0.drv' is not available
error: build log of '/nix/store/wpvh8w9dmdybh0ykxk05g83fwmpmfjxg-sunshine-0.16.0' is not available
error: build log of '/nix/store/ysvhw3dcxq14bl4kg08bd3bv9wv7v0z4-video-trimmer-0.8.0.drv' is not available
error: build log of '/nix/store/4p4nq6byakwqw9y1wpnjmyk6p7kh003h-video-trimmer-0.8.0' is not available
error: build log of '/nix/store/gmbmhn9dwn58bpld18acf6qcgf01q2yy-webcamoid-9.0.0.drv' is not available
error: build log of '/nix/store/pvlsjjqqgwbddblwwscg9yg1x8jxpvr6-webcamoid-9.0.0' is not available
$ /nix/store/81yi66w1q1spb27vp7blwbgb5myhwgjw-nix-2.11.0/bin/nix-shell /home/user/.cache/nixpkgs-review/pr-208726-10/shell.nix
error: Package ‘canon-cups-ufr2-5.40’ in /home/user/.cache/nixpkgs-review/pr-208726-10/nixpkgs/pkgs/misc/cups/drivers/canon/default.nix:209 has an unfree license (‘unfree’), refusing to evaluate.

       a) To temporarily allow unfree packages, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNFREE=1

        Note: For `nix shell`, `nix build`, `nix develop` or any other Nix 2.4+
        (Flake) command, `--impure` must be passed in order to read this
        environment variable.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnfree = true; }
       in configuration.nix to override this.

       Alternatively you can configure a predicate to allow specific packages:
         { nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
             "canon-cups-ufr2"
           ];
         }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnfree = true; }
       to ~/.config/nixpkgs/config.nix.
(use '--show-trace' to show detailed location information)
$ git worktree prune

```
Namely:

- ndi
- airwave
- ffmpeg-full
- pythonPackages.django-scim2
- cannon-cups-ufr2

and all their transitive dependencies. Is any of this failure actually _caused_ by the change in samba/talloc/sssd?
