From: "moritzschaefer" <moritzschaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System-wide GStreamer installation lacks access to basic plugins
Date: Thu, 08 Sep 2022 18:40:37 +0000
Message-ID: <187765.c1241090257@nixpkgs.nixlore.dev>
In-Reply-To: <187765@nixpkgs.nixlore.dev>
References: <187765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187765#issuecomment-1241090257
X-GitHub-Login: moritzschaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some more details on the case now. When installing gstreamer via configuration.nix, it somehow lacks an important plugin file:

gst-launch-1.0 (it's a wrapper script in nixos) successfully 'loads' most plugins automatically by adding  '/run/current-system/sw/lib/gstreamer-1.0' to the GST_PLUGIN_SYSTEM_PATH_1_0 environment variable.

However /run/current-system/sw/lib/gstreamer-1.0 lacks two important plugin files: libgstcoreelements.so and libgstcoretracers.so

When I install gstreamer (in addition to the system-installed gstreamer+plugins) with nix-shell -p, the environment variable GST_PLUGIN_SYSTEM_PATH_1_0 is preset in the normal bash environment and includes the path to the otherwise missing plugins.

I have no clue why these two files are not in /run/current-system/sw/lib/gstreamer-1.0 where all the other plugin files reside in. Another way to fix the issue, would be ot propagate the variable GST_PLUGIN_SYSTEM_PATH_1_0 in the user environment (again, I have no clue, why this variable is set correctly in the nix-shell environment, but not in my normal system).

Please, let me know if you have any suggestions on how to best workaround this issue.

To 'illustrate' the issue more concretely, I add a CLI session below that shows the issue pretty clearly:
```[I] moritz@mopad ~ [1]> echo $GST_PLUGIN_SYSTEM_PATH_1_0

[I] moritz@mopad ~> GST_DEBUG=2 gst-launch-1.0 autoaudiosrc !     audioconvert !   audioresample  !  audio/x-raw, rate=16000, channels=1, format=S16LE !         udpsink host=127.0.0.1 port=11111
0:00:00.004420933 905045      0x16540f0 WARN     GST_ELEMENT_FACTORY gstelementfactory.c:701:gst_element_factory_make_with_properties: no such element factory "capsfilter"!
0:00:00.004429972 905045      0x16540f0 ERROR                default gstutils.c:2161:gst_element_link_pads_filtered: Could not make a capsfilter
0:00:00.004441782 905045      0x16540f0 ERROR           GST_PIPELINE gst/parse/grammar.y:767:gst_parse_perform_link: could not link audioresample0 to udpsink0 with caps audio/x-raw, rate=(int)16000, channels=(int)1, format=(string)S16LE
WARNING: erroneous pipeline: could not link audioresample0 to udpsink0 with caps audio/x-raw, rate=(int)16000, channels=(int)1, format=(string)S16LE
[I] moritz@mopad ~ [1]> nix-shell -p gst_all_1.gstreamer

[nix-shell:~]$ echo $GST_PLUGIN_SYSTEM_PATH_1_0
/nix/store/frafzrcldrfsxkawjbxdm7hrpszx7qp9-gstreamer-1.20.1/lib/gstreamer-1.0:/nix/store/frafzrcldrfsxkawjbxdm7hrpszx7qp9-gstreamer-1.20.1/lib/gstreamer-1.0

[nix-shell:~]$ ls /nix/store/frafzrcldrfsxkawjbxdm7hrpszx7qp9-gstreamer-1.20.1/lib/gstreamer-1.0
libgstcoreelements.so  libgstcoretracers.so

[nix-shell:~]$ GST_DEBUG=2 gst-launch-1.0 autoaudiosrc !     audioconvert !   audioresample  !  audio/x-raw, rate=16000, channels=1, format=S16LE !         udpsink host=127.0.0.1 port=11111
Setting pipeline to PAUSED ...
Pipeline is live and does not need PREROLL ...
Pipeline is PREROLLED ...
Setting pipeline to PLAYING ...
New clock: GstPulseSrcClock
Redistribute latency...
0:00:00.030307234 906508      0x1de2120 WARN         audio-resampler audio-resampler.c:274:convert_taps_gint16_c: can't find exact taps
Redistribute latency...
^Chandling interrupt.
Interrupt: Stopping pipeline ...
Execution ended after 0:00:02.555674144
Setting pipeline to NULL ...
0:00:02.584285230 906508      0x1de2580 WARN                audiosrc gstaudiosrc.c:227:audioringbuffer_thread_func:<autoaudiosrc0-actual-src-puls> error reading data -1 (reason: Success), skipping segment
Freeing pipeline ...
```
