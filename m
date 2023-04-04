From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ipu6 webcam support
Date: Tue, 04 Apr 2023 15:41:13 +0000
Message-ID: <212799.c1496202329@nixpkgs.nixlore.dev>
In-Reply-To: <212799@nixpkgs.nixlore.dev>
References: <212799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212799#issuecomment-1496202329
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i got the previous error sorted out by adding `autopatchelf` for the bins. see [here](https://github.com/NixOS/nixpkgs/compare/master...betaboon:nixpkgs:wip-ipu6)

now trying to tackle this:
```sh
$ sudo rm -rf ~/.cache/gstreamer-1.0/
$ GST_DEBUG=2 sudo -E gst-launch-1.0 icamerasrc device-name=tpg_ipu6 ! video/x-raw,format=YUY2,width=1280,height=720 ! videoconvert ! ximagesink
0:00:00.172710684 63864       0xa34730 WARN                  ladspa gstladspa.c:508:plugin_init:<plugin118> no LADSPA plugins found, check LADSPA_PATH

(gst-plugin-scanner:63864): GLib-GObject-WARNING **: 17:39:57.551: type name '-a-png-encoder-pred' contains invalid characters

(gst-plugin-scanner:63864): GLib-GObject-CRITICAL **: 17:39:57.552: g_type_set_qdata: assertion 'node != NULL' failed

(gst-plugin-scanner:63864): GLib-GObject-CRITICAL **: 17:39:57.552: g_type_set_qdata: assertion 'node != NULL' failed

(gst-plugin-scanner:63864): GLib-GObject-WARNING **: 17:39:57.575: type name '-a-png-encoder-pred' contains invalid characters

(gst-plugin-scanner:63864): GLib-GObject-CRITICAL **: 17:39:57.575: g_type_set_qdata: assertion 'node != NULL' failed

(gst-plugin-scanner:63864): GLib-GObject-CRITICAL **: 17:39:57.575: g_type_set_qdata: assertion 'node != NULL' failed
0:00:00.297162744 63864       0xa34730 WARN                 nvcodec gstcudaloader.c:144:gst_cuda_load_library: Could not open library libcuda.so.1, /run/opengl-driver/lib/libcuda.so.1: cannot open shared object file: No such file or directory
0:00:00.297183211 63864       0xa34730 WARN                 nvcodec plugin.c:73:plugin_init: Failed to load cuda library
0:00:00.394583836 63864       0xa34730 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0x120000: 'AVR (Audio Visual Research)' is not mapped
0:00:00.394597036 63864       0xa34730 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0x180000: 'CAF (Apple Core Audio File)' is not mapped
0:00:00.394602230 63864       0xa34730 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0x100000: 'HTK (HMM Tool Kit)' is not mapped
0:00:00.394606747 63864       0xa34730 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0xc0000: 'MAT4 (GNU Octave 2.0 / Matlab 4.2)' is not mapped
0:00:00.394611793 63864       0xa34730 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0xd0000: 'MAT5 (GNU Octave 2.1 / Matlab 5.0)' is not mapped
0:00:00.394614989 63864       0xa34730 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0x210000: 'MPC (Akai MPC 2k)' is not mapped
0:00:00.394619990 63864       0xa34730 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0xe0000: 'PVF (Portable Voice Format)' is not mapped
0:00:00.394625176 63864       0xa34730 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0x160000: 'SD2 (Sound Designer II)' is not mapped
0:00:00.394629772 63864       0xa34730 WARN                 default gstsfelement.c:97:gst_sf_create_audio_template_caps: format 0x190000: 'WVE (Psion Series 3)' is not mapped
0:00:00.397870154 63864       0xa34730 WARN               souputils gstsoupelement.c:61:soup_element_init: Failed to load libsoup library
0:00:00.397969483 63864       0xa34730 WARN               souputils gstsoupelement.c:61:soup_element_init: Failed to load libsoup library
0:00:00.427630563 63864       0xa34730 WARN               vadisplay gstvadisplay.c:347:gst_va_display_initialize:<vadisplaydrm0> vaInitialize: unknown libva error
0:00:00.560534014 63862      0x1b808a0 WARN     GST_ELEMENT_FACTORY gstelementfactory.c:701:gst_element_factory_make_with_properties: no such element factory "capsfilter"!
0:00:00.560551047 63862      0x1b808a0 ERROR                default gstutils.c:2161:gst_element_link_pads_filtered: Could not make a capsfilter
0:00:00.560646570 63862      0x1b808a0 ERROR           GST_PIPELINE gst/parse/grammar.y:767:gst_parse_perform_link: could not link camerasrc0 to videoconvert0 with caps video/x-raw, format=(string)YUY2, width=(int)1280, height=(int)720
WARNING: erroneous pipeline: could not link camerasrc0 to videoconvert0 with caps video/x-raw, format=(string)YUY2, width=(int)1280, height=(int)720
```
