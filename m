From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.4.1 -> 2.4.2
Date: Sat, 26 Sep 2020 08:14:00 +0000
Message-ID: <97370.c699456517@nixpkgs.nixlore.dev>
In-Reply-To: <97370@nixpkgs.nixlore.dev>
References: <97370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97370#issuecomment-699456517
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I start it, I'm getting
<pre>
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
ALSA lib pcm_dsnoop.c:642:(snd_pcm_dsnoop_open) unable to open slave
ALSA lib pcm_dmix.c:1090:(snd_pcm_dmix_open) unable to open slave
ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.rear
ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.center_lfe
ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.side
ALSA lib pcm_dmix.c:1090:(snd_pcm_dmix_open) unable to open slave
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
jack server is not running or cannot be started
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
Expression 'stream->playback.pcm' failed in '/build/source/lib-src/portaudio-v19/src/hostapi/alsa/pa_linux_alsa.c', line: 4628
Expression 'stream->playback.pcm' failed in '/build/source/lib-src/portaudio-v19/src/hostapi/alsa/pa_linux_alsa.c', line: 4628
Expression 'stream->playback.pcm' failed in '/build/source/lib-src/portaudio-v19/src/hostapi/alsa/pa_linux_alsa.c', line: 4628

(audacity:13315): Pango-CRITICAL **: 10:09:25.200: pango_font_map_load_fontset: assertion 'fontmap != NULL' failed

(audacity:13315): GLib-GObject-CRITICAL **: 10:09:25.200: g_object_get_qdata: assertion 'G_IS_OBJECT (object)' failed

(audacity:13315): GLib-GObject-CRITICAL **: 10:09:25.200: g_object_replace_qdata: assertion 'G_IS_OBJECT (object)' failed
</pre>

with the last pair of errors repeating very fast.  The UI doesn't react.  On one start it got further (shown a dialog) and segfaulted immediately.

EDIT: that's with log
<pre>
Attempting to connect to Audacity failed...retrying
Fontconfig warning: "/etc/fonts/fonts.conf", line 86: unknown element "blank"
ALSA lib pcm_dsnoop.c:642:(snd_pcm_dsnoop_open) unable to open slave
ALSA lib pcm_dmix.c:1090:(snd_pcm_dmix_open) unable to open slave
ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.rear
ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.center_lfe
ALSA lib pcm.c:2731:(snd_pcm_open_noupdate) Unknown PCM cards.pcm.side
ALSA lib pcm_dmix.c:1090:(snd_pcm_dmix_open) unable to open slave
Cannot connect to server socket err = No such file or directory
Cannot connect to server request channel
jack server is not running or cannot be started
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
JackShmReadWritePtr::~JackShmReadWritePtr - Init not done for -1, skipping unlock
Expression 'stream->playback.pcm' failed in '/build/source/lib-src/portaudio-v19/src/hostapi/alsa/pa_linux_alsa.c', line: 4628
Expression 'stream->playback.pcm' failed in '/build/source/lib-src/portaudio-v19/src/hostapi/alsa/pa_linux_alsa.c', line: 4628
Expression 'stream->playback.pcm' failed in '/build/source/lib-src/portaudio-v19/src/hostapi/alsa/pa_linux_alsa.c', line: 4628

(audacity:14333): Pango-CRITICAL **: 10:15:19.472: pango_attr_iterator_get_font: assertion 'desc != NULL' failed

(audacity:14333): Pango-CRITICAL **: 10:15:19.472: pango_font_description_get_set_fields: assertion 'desc != NULL' failed

(audacity:14333): Pango-CRITICAL **: 10:15:19.623: pango_attr_iterator_get_font: assertion 'desc != NULL' failed

(audacity:14333): Pango-CRITICAL **: 10:15:19.623: pango_font_description_get_set_fields: assertion 'desc != NULL' failed
</pre>
