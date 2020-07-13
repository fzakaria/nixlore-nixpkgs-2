From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.03] Nautilus unable to open GVFS paths
Date: Mon, 13 Jul 2020 11:03:01 +0000
Message-ID: <89542.c657492616@nixpkgs.nixlore.dev>
In-Reply-To: <89542@nixpkgs.nixlore.dev>
References: <89542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89542#issuecomment-657492616
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay thanks! Not sure how to update, should I try the unstable channel?

Some more information about the GIO_EXTRA_MODULES variable:
```
<code>
onny@tuxzentrale ~> echo $GIO_EXTRA_MODULES
/nix/store/xy4bmni2icmrcjdrxjyxvv5msl7djpzv-dconf-0.34.0-lib/lib/gio/modules:/nix/store/xy4bmni2icmrcjdrxjyxvv5msl7djpzv-dconf-0.34.0-lib/lib/gio/modules

onny@tuxzentrale ~> ls -lahgs /nix/store/xy4bmni2icmrcjdrxjyxvv5msl7djpzv-dconf-0.34.0-lib/lib/gio/modules
total 84K
   0 dr-xr-xr-x 1 root  68 Jan  1  1970 ./
   0 dr-xr-xr-x 1 root  14 Jan  1  1970 ../
4.0K -r--r--r-- 1 root  39 Jan  1  1970 giomodule.cache
 80K -r-xr-xr-x 1 root 80K Jan  1  1970 libdconfsettings.so*
```
Edit:
I think there should be more files in ``lib/gio/modules`` folder. This is the content of this path in ArchLinux:
```
/usr/lib/gio/modules/
giomodule.cache       libgiognomeproxy.so*  libgiolibproxy.so*  libgioremote-volume-monitor.so*
libdconfsettings.so*  libgiognutls.so*      libgioopenssl.so*   libgvfsdbus.so*
```
// **edit**

Not sure if this will help but this is the content of the nautilus wrapper file ``/nix/store/hhrlrhfzd349wl3cw2rbg3lfrbz2zpic-system-path/bin/nautilus``:
```
#! /nix/store/hrpvwkjz04s9i4nmli843hyw9z4pwhww-bash-4.4-p23/bin/bash -e
export GIO_EXTRA_MODULES='/nix/store/xy4bmni2icmrcjdrxjyxvv5msl7djpzv-dconf-0.34.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GIO_EXTRA_MODULES='/nix/store/yf8gq6c2gzp3dvcl8ww6cna8d5jpgxjz-glib-networking-2.62.3/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GIO_EXTRA_MODULES='/nix/store/xy4bmni2icmrcjdrxjyxvv5msl7djpzv-dconf-0.34.0-lib/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GIO_EXTRA_MODULES='/nix/store/yf8gq6c2gzp3dvcl8ww6cna8d5jpgxjz-glib-networking-2.62.3/lib/gio/modules'${GIO_EXTRA_MODULES:+':'}$GIO_EXTRA_MODULES
export GDK_PIXBUF_MODULE_FILE='/nix/store/2gqdk4jaci74zs27l791j7fgwbfzd63i-librsvg-2.46.4/lib/gdk-pixbuf-2.0/2.10.0/loaders.cache'
export XDG_DATA_DIRS='/nix/store/4y5ird78yicid80g95iq1hzmshb7xjv9-gtk+3-3.24.13/share:/nix/store/7cqnrbxmy8f402cga1fygwfma2ipm75g-adwaita-icon-theme-3.34.3/share:/nix/store/m3xlgsji0jvpa2kibz4c3m5lbnnxv6k5-hicolor-icon-theme-0.17/share:/nix/store/c95l48hfdh7yr8283b4azgvw3nsmgjvc-cups-2.3.3/share:/nix/store/4y5ird78yicid80g95iq1hzmshb7xjv9-gtk+3-3.24.13/share:/nix/store/7cqnrbxmy8f402cga1fygwfma2ipm75g-adwaita-icon-theme-3.34.3/share:/nix/store/m3xlgsji0jvpa2kibz4c3m5lbnnxv6k5-hicolor-icon-theme-0.17/share:/nix/store/c95l48hfdh7yr8283b4azgvw3nsmgjvc-cups-2.3.3/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/4y5ird78yicid80g95iq1hzmshb7xjv9-gtk+3-3.24.13/share/gsettings-schemas/gtk+3-3.24.13:/nix/store/jxrngsp2832mjpdk0a7jhwrh7ky33db6-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0:/nix/store/9zhyng7mg9xxry91d1zzp17wpn9jvrj1-tracker-2.3.1/share/gsettings-schemas/tracker-2.3.1:/nix/store/1hffg4n42l5lz762sajxjl9c9snikbv4-tracker-miners-2.3.1/share/gsettings-schemas/tracker-miners-2.3.1:/nix/store/4y5ird78yicid80g95iq1hzmshb7xjv9-gtk+3-3.24.13/share/gsettings-schemas/gtk+3-3.24.13:/nix/store/jxrngsp2832mjpdk0a7jhwrh7ky33db6-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0:/nix/store/9zhyng7mg9xxry91d1zzp17wpn9jvrj1-tracker-2.3.1/share/gsettings-schemas/tracker-2.3.1:/nix/store/1hffg4n42l5lz762sajxjl9c9snikbv4-tracker-miners-2.3.1/share/gsettings-schemas/tracker-miners-2.3.1:/nix/store/4y5ird78yicid80g95iq1hzmshb7xjv9-gtk+3-3.24.13/share/gsettings-schemas/gtk+3-3.24.13:/nix/store/jxrngsp2832mjpdk0a7jhwrh7ky33db6-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0:/nix/store/9zhyng7mg9xxry91d1zzp17wpn9jvrj1-tracker-2.3.1/share/gsettings-schemas/tracker-2.3.1:/nix/store/1hffg4n42l5lz762sajxjl9c9snikbv4-tracker-miners-2.3.1/share/gsettings-schemas/tracker-miners-2.3.1:/nix/store/4y5ird78yicid80g95iq1hzmshb7xjv9-gtk+3-3.24.13/share/gsettings-schemas/gtk+3-3.24.13:/nix/store/jxrngsp2832mjpdk0a7jhwrh7ky33db6-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0:/nix/store/9zhyng7mg9xxry91d1zzp17wpn9jvrj1-tracker-2.3.1/share/gsettings-schemas/tracker-2.3.1:/nix/store/1hffg4n42l5lz762sajxjl9c9snikbv4-tracker-miners-2.3.1/share/gsettings-schemas/tracker-miners-2.3.1:/nix/store/4y5ird78yicid80g95iq1hzmshb7xjv9-gtk+3-3.24.13/share/gsettings-schemas/gtk+3-3.24.13:/nix/store/jxrngsp2832mjpdk0a7jhwrh7ky33db6-gsettings-desktop-schemas-3.34.0/share/gsettings-schemas/gsettings-desktop-schemas-3.34.0:/nix/store/9zhyng7mg9xxry91d1zzp17wpn9jvrj1-tracker-2.3.1/share/gsettings-schemas/tracker-2.3.1:/nix/store/1hffg4n42l5lz762sajxjl9c9snikbv4-tracker-miners-2.3.1/share/gsettings-schemas/tracker-miners-2.3.1:/nix/store/74sxmljxv7jp9kmy62nnrjnz4bs8q3zh-nautilus-3.34.2/share/gsettings-schemas/nautilus-3.34.2:/nix/store/74sxmljxv7jp9kmy62nnrjnz4bs8q3zh-nautilus-3.34.2/share/gsettings-schemas/nautilus-3.34.2'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/74sxmljxv7jp9kmy62nnrjnz4bs8q3zh-nautilus-3.34.2/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export GST_PLUGIN_SYSTEM_PATH_1_0='/nix/store/25nzfz0pvp5mynya5hbbbavibfpvpd9r-gstreamer-1.16.2/lib/gstreamer-1.0:/nix/store/nj489vjhihjs9rmh9g2s8sd6mqklbmb2-gst-plugins-base-1.16.2/lib/gstreamer-1.0:/nix/store/25nzfz0pvp5mynya5hbbbavibfpvpd9r-gstreamer-1.16.2/lib/gstreamer-1.0:/nix/store/nj489vjhihjs9rmh9g2s8sd6mqklbmb2-gst-plugins-base-1.16.2/lib/gstreamer-1.0'${GST_PLUGIN_SYSTEM_PATH_1_0:+':'}$GST_PLUGIN_SYSTEM_PATH_1_0
export GI_TYPELIB_PATH='/nix/store/065ycv2ghnq5jyx5hd47n36vr3cscgpk-gobject-introspection-1.62.0/lib/girepository-1.0:/nix/store/4y5ird78yicid80g95iq1hzmshb7xjv9-gtk+3-3.24.13/lib/girepository-1.0:/nix/store/2gqdk4jaci74zs27l791j7fgwbfzd63i-librsvg-2.46.4/lib/girepository-1.0:/nix/store/y3x1hwy5jgllzpl11hp5g2mwiwk3pmmi-gexiv2-0.12.0/lib/girepository-1.0:/nix/store/jxrngsp2832mjpdk0a7jhwrh7ky33db6-gsettings-desktop-schemas-3.34.0/lib/girepository-1.0:/nix/store/1nmhrhcx0d7si4jv4jhq2pgnwhj1gmw8-gnome-desktop-3.34.4/lib/girepository-1.0:/nix/store/25nzfz0pvp5mynya5hbbbavibfpvpd9r-gstreamer-1.16.2/lib/girepository-1.0:/nix/store/nj489vjhihjs9rmh9g2s8sd6mqklbmb2-gst-plugins-base-1.16.2/lib/girepository-1.0:/nix/store/bisn0mlzxsgq85i8h43xcp8npgfvdl4a-atk-2.34.1/lib/girepository-1.0:/nix/store/xxl3rk2nmsys32kb4i1wzawprz6c3fg4-gdk-pixbuf-2.40.0/lib/girepository-1.0:/nix/store/525mpza3png42i89xyvjk834kmhljvmf-pango-1.44.7/lib/girepository-1.0:/nix/store/cdc2cj8zpz92i6bj2sr7zzzbv82ngma2-libnotify-0.7.8/lib/girepository-1.0:/nix/store/9zhyng7mg9xxry91d1zzp17wpn9jvrj1-tracker-2.3.1/lib/girepository-1.0:/nix/store/5r5iw4m7dbsjp2c355zd7xvswq9w5i7r-gnome-autoar-0.2.4/lib/girepository-1.0:/nix/store/065ycv2ghnq5jyx5hd47n36vr3cscgpk-gobject-introspection-1.62.0/lib/girepository-1.0:/nix/store/4y5ird78yicid80g95iq1hzmshb7xjv9-gtk+3-3.24.13/lib/girepository-1.0:/nix/store/2gqdk4jaci74zs27l791j7fgwbfzd63i-librsvg-2.46.4/lib/girepository-1.0:/nix/store/y3x1hwy5jgllzpl11hp5g2mwiwk3pmmi-gexiv2-0.12.0/lib/girepository-1.0:/nix/store/jxrngsp2832mjpdk0a7jhwrh7ky33db6-gsettings-desktop-schemas-3.34.0/lib/girepository-1.0:/nix/store/1nmhrhcx0d7si4jv4jhq2pgnwhj1gmw8-gnome-desktop-3.34.4/lib/girepository-1.0:/nix/store/25nzfz0pvp5mynya5hbbbavibfpvpd9r-gstreamer-1.16.2/lib/girepository-1.0:/nix/store/nj489vjhihjs9rmh9g2s8sd6mqklbmb2-gst-plugins-base-1.16.2/lib/girepository-1.0:/nix/store/bisn0mlzxsgq85i8h43xcp8npgfvdl4a-atk-2.34.1/lib/girepository-1.0:/nix/store/xxl3rk2nmsys32kb4i1wzawprz6c3fg4-gdk-pixbuf-2.40.0/lib/girepository-1.0:/nix/store/525mpza3png42i89xyvjk834kmhljvmf-pango-1.44.7/lib/girepository-1.0:/nix/store/cdc2cj8zpz92i6bj2sr7zzzbv82ngma2-libnotify-0.7.8/lib/girepository-1.0:/nix/store/9zhyng7mg9xxry91d1zzp17wpn9jvrj1-tracker-2.3.1/lib/girepository-1.0:/nix/store/5r5iw4m7dbsjp2c355zd7xvswq9w5i7r-gnome-autoar-0.2.4/lib/girepository-1.0:/nix/store/065ycv2ghnq5jyx5hd47n36vr3cscgpk-gobject-introspection-1.62.0/lib/girepository-1.0:/nix/store/4y5ird78yicid80g95iq1hzmshb7xjv9-gtk+3-3.24.13/lib/girepository-1.0:/nix/store/2gqdk4jaci74zs27l791j7fgwbfzd63i-librsvg-2.46.4/lib/girepository-1.0:/nix/store/y3x1hwy5jgllzpl11hp5g2mwiwk3pmmi-gexiv2-0.12.0/lib/girepository-1.0:/nix/store/jxrngsp2832mjpdk0a7jhwrh7ky33db6-gsettings-desktop-schemas-3.34.0/lib/girepository-1.0:/nix/store/1nmhrhcx0d7si4jv4jhq2pgnwhj1gmw8-gnome-desktop-3.34.4/lib/girepository-1.0:/nix/store/25nzfz0pvp5mynya5hbbbavibfpvpd9r-gstreamer-1.16.2/lib/girepository-1.0:/nix/store/nj489vjhihjs9rmh9g2s8sd6mqklbmb2-gst-plugins-base-1.16.2/lib/girepository-1.0:/nix/store/bisn0mlzxsgq85i8h43xcp8npgfvdl4a-atk-2.34.1/lib/girepository-1.0:/nix/store/xxl3rk2nmsys32kb4i1wzawprz6c3fg4-gdk-pixbuf-2.40.0/lib/girepository-1.0:/nix/store/525mpza3png42i89xyvjk834kmhljvmf-pango-1.44.7/lib/girepository-1.0:/nix/store/cdc2cj8zpz92i6bj2sr7zzzbv82ngma2-libnotify-0.7.8/lib/girepository-1.0:/nix/store/9zhyng7mg9xxry91d1zzp17wpn9jvrj1-tracker-2.3.1/lib/girepository-1.0:/nix/store/5r5iw4m7dbsjp2c355zd7xvswq9w5i7r-gnome-autoar-0.2.4/lib/girepository-1.0'${GI_TYPELIB_PATH:+':'}$GI_TYPELIB_PATH
export XDG_DATA_DIRS='/nix/store/xxl3rk2nmsys32kb4i1wzawprz6c3fg4-gdk-pixbuf-2.40.0/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/2gqdk4jaci74zs27l791j7fgwbfzd63i-librsvg-2.46.4/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/gfxr6ywr7kl9ibyglcla2b8gxy8dsprk-shared-mime-info-1.13.1/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
exec -a "$0" "/nix/store/74sxmljxv7jp9kmy62nnrjnz4bs8q3zh-nautilus-3.34.2/bin/.nautilus-wrapped"  "$@"
```
**Edit:**
There seems to be no gvfs service running, don't know if this is normal:
```
onny@tuxzentrale ~> pgrep gvfs
onny@tuxzentrale ~> 
```
Gio also has issues mounting a share:
```
onny@tuxzentrale ~> gio mount smb://192.168.122.101/
gio: smb://192.168.122.101/: volume doesn’t implement mount
```
