From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ffmpeg-full build fails with enableLto
Date: Thu, 23 Sep 2021 13:59:50 +0000
Message-ID: <139168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139168
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`ffmpeg-full` on `nixpkgs-unstable` fails to build if `enableLto` is set to `true`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Build `ffmpeg-full` with `enableLto` set to `true`

### Expected behavior
`ffmpeg-full` should build

### Additional context

Full build log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/6a0ghyfms7nm8db2q1pvgvb38h838psi-ffmpeg-4.4.tar.bz2
source root is ffmpeg-4.4
setting SOURCE_DATE_EPOCH to timestamp 1617917322 of file ffmpeg-4.4/VERSION
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
patching script interpreter paths in .
./ffbuild/pkgconfig_generate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./ffbuild/version.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./tests/fate.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./tests/fate/source-check.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./tests/fate-run.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./tests/copycooker.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./doc/doxy-wrapper.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./compat/windows/makedef: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./compat/windows/mslink: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./compat/cuda/ptx2c.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./compat/solaris/make_sunver.pl: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/0160hhpdql1b6g6b696wkwh9kp2pzgi3-perl-5.34.0/bin/perl"
./tools/target_dec_fate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./tools/unwrap-diff: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./tools/gen-rc: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./tools/cl2c: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./tools/make_chlayout_test: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/0160hhpdql1b6g6b696wkwh9kp2pzgi3-perl-5.34.0/bin/perl"
./tools/dvd2concat: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/0160hhpdql1b6g6b696wkwh9kp2pzgi3-perl-5.34.0/bin/perl"
./tools/missing_codec_desc: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./tools/clean-diff: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./tools/patcheck: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./tools/plotframes: interpreter directive changed from "#!/usr/bin/env perl" to "/nix/store/0160hhpdql1b6g6b696wkwh9kp2pzgi3-perl-5.34.0/bin/perl"
./tools/bisect-create: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./tools/libav-merge-next-commit: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./tools/murge: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
./configure: interpreter directive changed from "#!/bin/sh" to "/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/sh"
applying patch /nix/store/cbxdnrkrkcl4xhfwyxqrshhqxpj77nvf-CVE-2021-33815.patch
patching file libavcodec/exr.c
applying patch /nix/store/qvmhmfdpzlm02l1rkp4544cjnsb55ql8-CVE-2021-38114.patch
patching file libavcodec/dnxhddec.c
applying patch /nix/store/vym9rzpmnwjip5imdjv9xxygglq37hb8-ffmpeg_fix_incorrect_segment_length_in_hls.patch
patching file libavformat/hlsenc.c
Hunk #1 succeeded at 2672 (offset 22 lines).
@nix { "action": "setPhase", "phase": "configurePhase" }
configuring
configure flags: --disable-static --prefix=/nix/store/5jidy87c9jmsxfzi80sh5l6zia94yi4q-ffmpeg-full-4.4 --target_os=linux --arch=x86_64 --enable-gpl --enable-version3 --disable-nonfree --enable-shared --enable-pic --disable-small --enable-runtime-cpudetect --enable-lto --enable-gray --enable-swscale-alpha --enable-hardcoded-tables --enable-safe-bitstream-reader --enable-pthreads --disable-w32threads --disable-os2threads --enable-network --enable-pixelutils --enable-ffmpeg --enable-ffplay --enable-ffprobe --enable-avcodec --enable-avdevice --enable-avfilter --enable-avformat --enable-avresample --enable-avutil --enable-postproc --enable-swresample --enable-swscale --enable-doc --disable-htmlpages --enable-manpages --disable-podpages --disable-txtpages --enable-bzlib --enable-libcelt --enable-libdav1d --disable-libfdk-aac --disable-libflite --enable-fontconfig --enable-libfreetype --enable-frei0r --enable-libfribidi --enable-libgme --enable-gnutls --enable-libgsm --enable-ladspa --enable-libmp3lame --enable-libaom --enable-libass --enable-libbluray --enable-libbs2b --enable-libdc1394 --enable-libdrm --enable-iconv --enable-libjack --enable-libmfx --enable-libmodplug --enable-libmysofa --enable-libopus --enable-librsvg --enable-libsrt --enable-libssh --enable-libtheora --enable-libv4l2 --enable-vaapi --enable-vdpau --enable-libvorbis --enable-libvmaf --enable-libvpx --enable-libwebp --enable-xlib --enable-libxcb --enable-libxcb-shm --enable-libxcb-xfixes --enable-libxcb-shape --enable-lzma --enable-nvenc --enable-openal --enable-libopencore-amrnb --disable-opengl --enable-libopenjpeg --disable-openssl --enable-libpulse --disable-librav1e --enable-libsvtav1 --enable-librtmp --enable-sdl2 --enable-libsoxr --enable-libspeex --enable-libvidstab --enable-libvo-amrwbenc --enable-libx264 --enable-libx265 --enable-libxavs --enable-libxvid --enable-libzmq --enable-zlib --enable-vulkan --enable-libglslang --enable-libsmbclient --disable-debug --enable-optimizations --disable-extra-warnings --disable-stripping
install prefix            /nix/store/5jidy87c9jmsxfzi80sh5l6zia94yi4q-ffmpeg-full-4.4
source path               .
C compiler                gcc
C library                 glibc
ARCH                      x86 (generic)
big-endian                no
runtime cpu detection     yes
standalone assembly       yes
x86 assembler             yasm
MMX enabled               yes
MMXEXT enabled            yes
3DNow! enabled            yes
3DNow! extended enabled   yes
SSE enabled               yes
SSSE3 enabled             yes
AESNI enabled             yes
AVX enabled               yes
AVX2 enabled              yes
AVX-512 enabled           yes
XOP enabled               yes
FMA3 enabled              yes
FMA4 enabled              yes
i686 features enabled     yes
CMOV is fast              yes
EBX available             yes
EBP available             yes
debug symbols             no
strip symbols             no
optimize for size         no
optimizations             yes
static                    no
shared                    yes
postprocessing support    yes
network support           yes
threading support         pthreads
safe bitstream reader     yes
texi2html enabled         no
perl enabled              yes
pod2man enabled           yes
makeinfo enabled          yes
makeinfo supports HTML    yes

External libraries:
alsa                    libjack                 libvmaf
bzlib                   libmodplug              libvo_amrwbenc
frei0r                  libmp3lame              libvorbis
gnutls                  libmysofa               libvpx
iconv                   libopencore_amrnb       libwebp
ladspa                  libopenjpeg             libx264
libaom                  libopus                 libx265
libass                  libpulse                libxavs
libbluray               librsvg                 libxcb
libbs2b                 librtmp                 libxcb_shape
libcelt                 libsmbclient            libxcb_shm
libdav1d                libsmbclient            libxcb_xfixes
libdc1394               libsoxr                 libxvid
libdrm                  libspeex                libzmq
libfontconfig           libsrt                  lzma
libfreetype             libssh                  openal
libfribidi              libsvtav1               sdl2
libglslang              libtheora               xlib
libgme                  libv4l2                 zlib
libgsm                  libvidstab

External libraries providing hardware acceleration:
cuda                    nvdec                   vdpau
cuvid                   nvenc                   vulkan
ffnvcodec               v4l2_m2m
libmfx                  vaapi

Libraries:
avcodec                 avformat                postproc
avdevice                avresample              swresample
avfilter                avutil                  swscale

Programs:
ffmpeg                  ffplay                  ffprobe

Enabled decoders:
aac                     frwu                    pcm_u32le
aac_fixed               g2m                     pcm_u8
aac_latm                g723_1                  pcm_vidc
aasc                    g729                    pcx
ac3                     gdv                     pfm
ac3_fixed               gif                     pgm
acelp_kelvin            gremlin_dpcm            pgmyuv
adpcm_4xm               gsm                     pgssub
adpcm_adx               gsm_ms                  pgx
adpcm_afc               h261                    photocd
adpcm_agm               h263                    pictor
adpcm_aica              h263_v4l2m2m            pixlet
adpcm_argo              h263i                   pjs
adpcm_ct                h263p                   png
adpcm_dtk               h264                    ppm
adpcm_ea                h264_cuvid              prores
adpcm_ea_maxis_xa       h264_qsv                prosumer
adpcm_ea_r1             h264_v4l2m2m            psd
adpcm_ea_r2             hap                     ptx
adpcm_ea_r3             hca                     qcelp
adpcm_ea_xas            hcom                    qdm2
adpcm_g722              hevc                    qdmc
adpcm_g726              hevc_cuvid              qdraw
adpcm_g726le            hevc_qsv                qpeg
adpcm_ima_alp           hevc_v4l2m2m            qtrle
adpcm_ima_amv           hnm4_video              r10k
adpcm_ima_apc           hq_hqa                  r210
adpcm_ima_apm           hqx                     ra_144
adpcm_ima_cunning       huffyuv                 ra_288
adpcm_ima_dat4          hymt                    ralf
adpcm_ima_dk3           iac                     rasc
adpcm_ima_dk4           idcin                   rawvideo
adpcm_ima_ea_eacs       idf                     realtext
adpcm_ima_ea_sead       iff_ilbm                rl2
adpcm_ima_iss           ilbc                    roq
adpcm_ima_moflex        imc                     roq_dpcm
adpcm_ima_mtf           imm4                    rpza
adpcm_ima_oki           imm5                    rscc
adpcm_ima_qt            indeo2                  rv10
adpcm_ima_rad           indeo3                  rv20
adpcm_ima_smjpeg        indeo4                  rv30
adpcm_ima_ssi           indeo5                  rv40
adpcm_ima_wav           interplay_acm           s302m
adpcm_ima_ws            interplay_dpcm          sami
adpcm_ms                interplay_video         sanm
adpcm_mtaf              ipu                     sbc
adpcm_psx               jacosub                 scpr
adpcm_sbpro_2           jpeg2000                screenpresso
adpcm_sbpro_3           jpegls                  sdx2_dpcm
adpcm_sbpro_4           jv                      sga
adpcm_swf               kgv1                    sgi
adpcm_thp               kmvc                    sgirle
adpcm_thp_le            lagarith                sheervideo
adpcm_vima              libaom_av1              shorten
adpcm_xa                libcelt                 simbiosis_imx
adpcm_yamaha            libdav1d                sipr
adpcm_zork              libgsm                  siren
agm                     libgsm_ms               smackaud
aic                     libopencore_amrnb       smacker
alac                    libopenjpeg             smc
alias_pix               libopus                 smvjpeg
als                     librsvg                 snow
amrnb                   libspeex                sol_dpcm
amrwb                   libvorbis               sonic
amv                     libvpx_vp8              sp5x
anm                     libvpx_vp9              speedhq
ansi                    loco                    srgc
ape                     lscr                    srt
apng                    m101                    ssa
aptx                    mace3                   stl
aptx_hd                 mace6                   subrip
arbc                    magicyuv                subviewer
argo                    mdec                    subviewer1
ass                     metasound               sunrast
asv1                    microdvd                svq1
asv2                    mimic                   svq3
atrac1                  mjpeg                   tak
atrac3                  mjpeg_cuvid             targa
atrac3al                mjpeg_qsv               targa_y216
atrac3p                 mjpegb                  tdsc
atrac3pal               mlp                     text
atrac9                  mmvideo                 theora
aura                    mobiclip                thp
aura2                   motionpixels            tiertexseqvideo
av1                     movtext                 tiff
av1_qsv                 mp1                     tmv
avrn                    mp1float                truehd
avrp                    mp2                     truemotion1
avs                     mp2float                truemotion2
avui                    mp3                     truemotion2rt
ayuv                    mp3adu                  truespeech
bethsoftvid             mp3adufloat             tscc
bfi                     mp3float                tscc2
bink                    mp3on4                  tta
binkaudio_dct           mp3on4float             twinvq
binkaudio_rdft          mpc7                    txd
bintext                 mpc8                    ulti
bitpacked               mpeg1_cuvid             utvideo
bmp                     mpeg1_v4l2m2m           v210
bmv_audio               mpeg1video              v210x
bmv_video               mpeg2_cuvid             v308
brender_pix             mpeg2_qsv               v408
c93                     mpeg2_v4l2m2m           v410
cavs                    mpeg2video              vb
ccaption                mpeg4                   vble
cdgraphics              mpeg4_cuvid             vc1
cdtoons                 mpeg4_v4l2m2m           vc1_cuvid
cdxl                    mpegvideo               vc1_qsv
cfhd                    mpl2                    vc1_v4l2m2m
cinepak                 msa1                    vc1image
clearvideo              mscc                    vcr1
cljr                    msmpeg4v1               vmdaudio
cllc                    msmpeg4v2               vmdvideo
comfortnoise            msmpeg4v3               vmnc
cook                    msp2                    vorbis
cpia                    msrle                   vp3
cri                     mss1                    vp4
cscd                    mss2                    vp5
cyuv                    msvideo1                vp6
dca                     mszh                    vp6a
dds                     mts2                    vp6f
derf_dpcm               mv30                    vp7
dfa                     mvc1                    vp8
dirac                   mvc2                    vp8_cuvid
dnxhd                   mvdv                    vp8_qsv
dolby_e                 mvha                    vp8_v4l2m2m
dpx                     mwsc                    vp9
dsd_lsbf                mxpeg                   vp9_cuvid
dsd_lsbf_planar         nellymoser              vp9_qsv
dsd_msbf                notchlc                 vp9_v4l2m2m
dsd_msbf_planar         nuv                     vplayer
dsicinaudio             on2avc                  vqa
dsicinvideo             opus                    wavpack
dss_sp                  paf_audio               wcmv
dst                     paf_video               webp
dvaudio                 pam                     webvtt
dvbsub                  pbm                     wmalossless
dvdsub                  pcm_alaw                wmapro
dvvideo                 pcm_bluray              wmav1
dxa                     pcm_dvd                 wmav2
dxtory                  pcm_f16le               wmavoice
dxv                     pcm_f24le               wmv1
eac3                    pcm_f32be               wmv2
eacmv                   pcm_f32le               wmv3
eamad                   pcm_f64be               wmv3image
eatgq                   pcm_f64le               wnv1
eatgv                   pcm_lxf                 wrapped_avframe
eatqi                   pcm_mulaw               ws_snd1
eightbps                pcm_s16be               xan_dpcm
eightsvx_exp            pcm_s16be_planar        xan_wc3
eightsvx_fib            pcm_s16le               xan_wc4
escape124               pcm_s16le_planar        xbin
escape130               pcm_s24be               xbm
evrc                    pcm_s24daud             xface
exr                     pcm_s24le               xl
fastaudio               pcm_s24le_planar        xma1
ffv1                    pcm_s32be               xma2
ffvhuff                 pcm_s32le               xpm
ffwavesynth             pcm_s32le_planar        xsub
fic                     pcm_s64be               xwd
fits                    pcm_s64le               y41p
flac                    pcm_s8                  ylc
flashsv                 pcm_s8_planar           yop
flashsv2                pcm_sga                 yuv4
flic                    pcm_u16be               zero12v
flv                     pcm_u16le               zerocodec
fmvc                    pcm_u24be               zlib
fourxm                  pcm_u24le               zmbv
fraps                   pcm_u32be

Enabled encoders:
a64multi                libgsm                  pcm_u24be
a64multi5               libgsm_ms               pcm_u24le
aac                     libmp3lame              pcm_u32be
ac3                     libopencore_amrnb       pcm_u32le
ac3_fixed               libopenjpeg             pcm_u8
adpcm_adx               libopus                 pcm_vidc
adpcm_argo              libspeex                pcx
adpcm_g722              libsvtav1               pfm
adpcm_g726              libtheora               pgm
adpcm_g726le            libvo_amrwbenc          pgmyuv
adpcm_ima_alp           libvorbis               png
adpcm_ima_amv           libvpx_vp8              ppm
adpcm_ima_apm           libvpx_vp9              prores
adpcm_ima_qt            libwebp                 prores_aw
adpcm_ima_ssi           libwebp_anim            prores_ks
adpcm_ima_wav           libx264                 qtrle
adpcm_ms                libx264rgb              r10k
adpcm_swf               libx265                 r210
adpcm_yamaha            libxavs                 ra_144
alac                    libxvid                 rawvideo
alias_pix               ljpeg                   roq
amv                     magicyuv                roq_dpcm
apng                    mjpeg                   rpza
aptx                    mjpeg_qsv               rv10
aptx_hd                 mjpeg_vaapi             rv20
ass                     mlp                     s302m
asv1                    movtext                 sbc
asv2                    mp2                     sgi
avrp                    mp2fixed                snow
avui                    mpeg1video              sonic
ayuv                    mpeg2_qsv               sonic_ls
bmp                     mpeg2_vaapi             speedhq
cfhd                    mpeg2video              srt
cinepak                 mpeg4                   ssa
cljr                    mpeg4_v4l2m2m           subrip
comfortnoise            msmpeg4v2               sunrast
dca                     msmpeg4v3               svq1
dnxhd                   msvideo1                targa
dpx                     nellymoser              text
dvbsub                  nvenc                   tiff
dvdsub                  nvenc_h264              truehd
dvvideo                 nvenc_hevc              tta
eac3                    opus                    ttml
exr                     pam                     utvideo
ffv1                    pbm                     v210
ffvhuff                 pcm_alaw                v308
fits                    pcm_dvd                 v408
flac                    pcm_f32be               v410
flashsv                 pcm_f32le               vc2
flashsv2                pcm_f64be               vorbis
flv                     pcm_f64le               vp8_v4l2m2m
g723_1                  pcm_mulaw               vp8_vaapi
gif                     pcm_s16be               vp9_qsv
h261                    pcm_s16be_planar        vp9_vaapi
h263                    pcm_s16le               wavpack
h263_v4l2m2m            pcm_s16le_planar        webvtt
h263p                   pcm_s24be               wmav1
h264_nvenc              pcm_s24daud             wmav2
h264_qsv                pcm_s24le               wmv1
h264_v4l2m2m            pcm_s24le_planar        wmv2
h264_vaapi              pcm_s32be               wrapped_avframe
hevc_nvenc              pcm_s32le               xbm
hevc_qsv                pcm_s32le_planar        xface
hevc_v4l2m2m            pcm_s64be               xsub
hevc_vaapi              pcm_s64le               xwd
huffyuv                 pcm_s8                  y41p
jpeg2000                pcm_s8_planar           yuv4
jpegls                  pcm_u16be               zlib
libaom_av1              pcm_u16le               zmbv

Enabled hwaccels:
av1_vaapi               mpeg1_nvdec             vc1_vdpau
h263_vaapi              mpeg1_vdpau             vp8_nvdec
h264_nvdec              mpeg2_nvdec             vp8_vaapi
h264_vaapi              mpeg2_vaapi             vp9_nvdec
h264_vdpau              mpeg2_vdpau             vp9_vaapi
hevc_nvdec              mpeg4_nvdec             vp9_vdpau
hevc_vaapi              mpeg4_vaapi             wmv3_nvdec
hevc_vdpau              mpeg4_vdpau             wmv3_vaapi
mjpeg_nvdec             vc1_nvdec               wmv3_vdpau
mjpeg_vaapi             vc1_vaapi

Enabled parsers:
aac                     dvd_nav                 opus
aac_latm                dvdsub                  png
ac3                     flac                    pnm
adx                     g723_1                  rv30
av1                     g729                    rv40
avs2                    gif                     sbc
avs3                    gsm                     sipr
bmp                     h261                    tak
cavsvideo               h263                    vc1
cook                    h264                    vorbis
cri                     hevc                    vp3
dca                     ipu                     vp8
dirac                   jpeg2000                vp9
dnxhd                   mjpeg                   webp
dolby_e                 mlp                     xbm
dpx                     mpeg4video              xma
dvaudio                 mpegaudio
dvbsub                  mpegvideo

Enabled demuxers:
aa                      idcin                   pcm_mulaw
aac                     idf                     pcm_s16be
aax                     iff                     pcm_s16le
ac3                     ifv                     pcm_s24be
ace                     ilbc                    pcm_s24le
acm                     image2                  pcm_s32be
act                     image2_alias_pix        pcm_s32le
adf                     image2_brender_pix      pcm_s8
adp                     image2pipe              pcm_u16be
ads                     image_bmp_pipe          pcm_u16le
adx                     image_cri_pipe          pcm_u24be
aea                     image_dds_pipe          pcm_u24le
afc                     image_dpx_pipe          pcm_u32be
aiff                    image_exr_pipe          pcm_u32le
aix                     image_gif_pipe          pcm_u8
alp                     image_j2k_pipe          pcm_vidc
amr                     image_jpeg_pipe         pjs
amrnb                   image_jpegls_pipe       pmp
amrwb                   image_pam_pipe          pp_bnk
anm                     image_pbm_pipe          pva
apc                     image_pcx_pipe          pvf
ape                     image_pgm_pipe          qcp
apm                     image_pgmyuv_pipe       r3d
apng                    image_pgx_pipe          rawvideo
aptx                    image_photocd_pipe      realtext
aptx_hd                 image_pictor_pipe       redspark
aqtitle                 image_png_pipe          rl2
argo_asf                image_ppm_pipe          rm
argo_brp                image_psd_pipe          roq
asf                     image_qdraw_pipe        rpl
asf_o                   image_sgi_pipe          rsd
ass                     image_sunrast_pipe      rso
ast                     image_svg_pipe          rtp
au                      image_tiff_pipe         rtsp
av1                     image_webp_pipe         s337m
avi                     image_xbm_pipe          sami
avr                     image_xpm_pipe          sap
avs                     image_xwd_pipe          sbc
avs2                    ingenient               sbg
avs3                    ipmovie                 scc
bethsoftvid             ipu                     sdp
bfi                     ircam                   sdr2
bfstm                   iss                     sds
bink                    iv8                     sdx
binka                   ivf                     segafilm
bintext                 ivr                     ser
bit                     jacosub                 sga
bmv                     jv                      shorten
boa                     kux                     siff
brstm                   kvag                    simbiosis_imx
c93                     libgme                  sln
caf                     libmodplug              smacker
cavsvideo               live_flv                smjpeg
cdg                     lmlm4                   smush
cdxl                    loas                    sol
cine                    lrc                     sox
codec2                  luodat                  spdif
codec2raw               lvf                     srt
concat                  lxf                     stl
data                    m4v                     str
daud                    matroska                subviewer
dcstr                   mca                     subviewer1
derf                    mcc                     sup
dfa                     mgsts                   svag
dhav                    microdvd                svs
dirac                   mjpeg                   swf
dnxhd                   mjpeg_2000              tak
dsf                     mlp                     tedcaptions
dsicin                  mlv                     thp
dss                     mm                      threedostr
dts                     mmf                     tiertexseq
dtshd                   mods                    tmv
dv                      moflex                  truehd
dvbsub                  mov                     tta
dvbtxt                  mp3                     tty
dxa                     mpc                     txd
ea                      mpc8                    ty
ea_cdata                mpegps                  v210
eac3                    mpegts                  v210x
epaf                    mpegtsraw               vag
ffmetadata              mpegvideo               vc1
filmstrip               mpjpeg                  vc1t
fits                    mpl2                    vividas
flac                    mpsub                   vivo
flic                    msf                     vmd
flv                     msnwc_tcp               vobsub
fourxm                  msp                     voc
frm                     mtaf                    vpk
fsb                     mtv                     vplayer
fwse                    musx                    vqf
g722                    mv                      w64
g723_1                  mvi                     wav
g726                    mxf                     wc3
g726le                  mxg                     webm_dash_manifest
g729                    nc                      webvtt
gdv                     nistsphere              wsaud
genh                    nsp                     wsd
gif                     nsv                     wsvqa
gsm                     nut                     wtv
gxf                     nuv                     wv
h261                    obu                     wve
h263                    ogg                     xa
h264                    oma                     xbin
hca                     paf                     xmv
hcom                    pcm_alaw                xvag
hevc                    pcm_f32be               xwma
hls                     pcm_f32le               yop
hnm                     pcm_f64be               yuv4mpegpipe
ico                     pcm_f64le

Enabled muxers:
a64                     hds                     pcm_s32be
ac3                     hevc                    pcm_s32le
adts                    hls                     pcm_s8
adx                     ico                     pcm_u16be
aiff                    ilbc                    pcm_u16le
alp                     image2                  pcm_u24be
amr                     image2pipe              pcm_u24le
amv                     ipod                    pcm_u32be
apm                     ircam                   pcm_u32le
apng                    ismv                    pcm_u8
aptx                    ivf                     pcm_vidc
aptx_hd                 jacosub                 psp
argo_asf                kvag                    rawvideo
asf                     latm                    rm
asf_stream              lrc                     roq
ass                     m4v                     rso
ast                     matroska                rtp
au                      matroska_audio          rtp_mpegts
avi                     md5                     rtsp
avm2                    microdvd                sap
avs2                    mjpeg                   sbc
bit                     mkvtimestamp_v2         scc
caf                     mlp                     segafilm
cavsvideo               mmf                     segment
codec2                  mov                     singlejpeg
codec2raw               mp2                     smjpeg
crc                     mp3                     smoothstreaming
dash                    mp4                     sox
data                    mpeg1system             spdif
daud                    mpeg1vcd                spx
dirac                   mpeg1video              srt
dnxhd                   mpeg2dvd                stream_segment
dts                     mpeg2svcd               streamhash
dv                      mpeg2video              sup
eac3                    mpeg2vob                swf
f4v                     mpegts                  tee
ffmetadata              mpjpeg                  tg2
fifo                    mxf                     tgp
fifo_test               mxf_d10                 truehd
filmstrip               mxf_opatom              tta
fits                    null                    ttml
flac                    nut                     uncodedframecrc
flv                     oga                     vc1
framecrc                ogg                     vc1t
framehash               ogv                     voc
framemd5                oma                     w64
g722                    opus                    wav
g723_1                  pcm_alaw                webm
g726                    pcm_f32be               webm_chunk
g726le                  pcm_f32le               webm_dash_manifest
gif                     pcm_f64be               webp
gsm                     pcm_f64le               webvtt
gxf                     pcm_mulaw               wtv
h261                    pcm_s16be               wv
h263                    pcm_s16le               yuv4mpegpipe
h264                    pcm_s24be
hash                    pcm_s24le

Enabled protocols:
async                   https                   mmst
bluray                  icecast                 pipe
cache                   librtmp                 prompeg
concat                  librtmpe                rtp
crypto                  librtmps                srtp
data                    librtmpt                subfile
file                    librtmpte               tcp
ftp                     libsmbclient            tee
gopher                  libsrt                  tls
gophers                 libssh                  udp
hls                     libzmq                  udplite
http                    md5                     unix
httpproxy               mmsh

Enabled filters:
abench                  dedot                   pan
abitscope               deesser                 perms
acompressor             deflate                 perspective
acontrast               deflicker               phase
acopy                   deinterlace_qsv         photosensitivity
acrossfade              deinterlace_vaapi       pixdesctest
acrossover              dejudder                pixscope
acrusher                delogo                  pp
acue                    denoise_vaapi           pp7
addroi                  derain                  premultiply
adeclick                deshake                 prewitt
adeclip                 despill                 procamp_vaapi
adelay                  detelecine              pseudocolor
adenorm                 dilation                psnr
aderivative             displace                pullup
adrawgraph              dnn_processing          qp
aecho                   doubleweave             random
aemphasis               drawbox                 readeia608
aeval                   drawgraph               readvitc
aevalsrc                drawgrid                realtime
aexciter                drawtext                remap
afade                   drmeter                 removegrain
afftdn                  dynaudnorm              removelogo
afftfilt                earwax                  repeatfields
afifo                   ebur128                 replaygain
afir                    edgedetect              resample
afirsrc                 elbg                    reverse
aformat                 entropy                 rgbashift
afreqshift              epx                     rgbtestsrc
agate                   eq                      roberts
agraphmonitor           equalizer               rotate
ahistogram              erosion                 sab
aiir                    estdif                  scale
aintegral               exposure                scale2ref
ainterleave             extractplanes           scale_qsv
alimiter                extrastereo             scale_vaapi
allpass                 fade                    scale_vulkan
allrgb                  fftdnoiz                scdet
allyuv                  fftfilt                 scroll
aloop                   field                   select
alphaextract            fieldhint               selectivecolor
alphamerge              fieldmatch              sendcmd
amerge                  fieldorder              separatefields
ametadata               fifo                    setdar
amix                    fillborders             setfield
amovie                  find_rect               setparams
amplify                 firequalizer            setpts
amultiply               flanger                 setrange
anequalizer             floodfill               setsar
anlmdn                  format                  settb
anlms                   fps                     sharpness_vaapi
anoisesrc               framepack               shear
anull                   framerate               showcqt
anullsink               framestep               showfreqs
anullsrc                freezedetect            showinfo
apad                    freezeframes            showpalette
aperms                  frei0r                  showspatial
aphasemeter             frei0r_src              showspectrum
aphaser                 fspp                    showspectrumpic
aphaseshift             gblur                   showvolume
apulsator               geq                     showwaves
arealtime               gradfun                 showwavespic
aresample               gradients               shuffleframes
areverse                graphmonitor            shufflepixels
arnndn                  greyedge                shuffleplanes
aselect                 haas                    sidechaincompress
asendcmd                haldclut                sidechaingate
asetnsamples            haldclutsrc             sidedata
asetpts                 hdcd                    sierpinski
asetrate                headphone               signalstats
asettb                  hflip                   signature
ashowinfo               highpass                silencedetect
asidedata               highshelf               silenceremove
asoftclip               hilbert                 sinc
asplit                  histeq                  sine
ass                     histogram               smartblur
astats                  hqdn3d                  smptebars
astreamselect           hqx                     smptehdbars
asubboost               hstack                  sobel
asubcut                 hue                     sofalizer
asupercut               hwdownload              spectrumsynth
asuperpass              hwmap                   speechnorm
asuperstop              hwupload                split
atadenoise              hwupload_cuda           spp
atempo                  hysteresis              sr
atrim                   identity                ssim
avectorscope            idet                    stereo3d
avgblur                 il                      stereotools
avgblur_vulkan          inflate                 stereowiden
axcorrelate             interlace               streamselect
azmq                    interleave              subtitles
bandpass                join                    super2xsai
bandreject              kerndeint               superequalizer
bass                    kirsch                  surround
bbox                    ladspa                  swaprect
bench                   lagfun                  swapuv
bilateral               lenscorrection          tblend
biquad                  libvmaf                 telecine
bitplanenoise           life                    testsrc
blackdetect             limiter                 testsrc2
blackframe              loop                    thistogram
blend                   loudnorm                threshold
bm3d                    lowpass                 thumbnail
boxblur                 lowshelf                tile
bs2b                    lumakey                 tinterlace
bwdif                   lut                     tlut2
cas                     lut1d                   tmedian
cellauto                lut2                    tmidequalizer
channelmap              lut3d                   tmix
channelsplit            lutrgb                  tonemap
chorus                  lutyuv                  tonemap_vaapi
chromaber_vulkan        mandelbrot              tpad
chromahold              maskedclamp             transpose
chromakey               maskedmax               transpose_vaapi
chromanr                maskedmerge             treble
chromashift             maskedmin               tremolo
ciescope                maskedthreshold         trim
codecview               maskfun                 unpremultiply
color                   mcdeint                 unsharp
colorbalance            mcompand                untile
colorchannelmixer       median                  uspp
colorcontrast           mergeplanes             v360
colorcorrect            mestimate               vaguedenoiser
colorhold               metadata                vectorscope
colorize                midequalizer            vflip
colorkey                minterpolate            vfrdet
colorlevels             mix                     vibrance
colormatrix             monochrome              vibrato
colorspace              movie                   vidstabdetect
colortemperature        mpdecimate              vidstabtransform
compand                 mptestsrc               vif
compensationdelay       msad                    vignette
concat                  negate                  vmafmotion
convolution             nlmeans                 volume
convolve                nnedi                   volumedetect
copy                    noformat                vpp_qsv
cover_rect              noise                   vstack
crop                    normalize               w3fdif
cropdetect              null                    waveform
crossfeed               nullsink                weave
crystalizer             nullsrc                 xbr
cue                     oscilloscope            xfade
curves                  overlay                 xmedian
datascope               overlay_qsv             xstack
dblur                   overlay_vulkan          yadif
dcshift                 owdenoise               yaepblur
dctdnoiz                pad                     yuvtestsrc
deband                  pal100bars              zmq
deblock                 pal75bars               zoompan
decimate                palettegen
deconvolve              paletteuse

Enabled bsfs:
aac_adtstoasc           hapqa_extract           pcm_rechunk
av1_frame_merge         hevc_metadata           prores_metadata
av1_frame_split         hevc_mp4toannexb        remove_extradata
av1_metadata            imx_dump_header         setts
chomp                   mjpeg2jpeg              text2movsub
dca_core                mjpega_dump_header      trace_headers
dump_extradata          mov2textsub             truehd_core
eac3_core               mp3_header_decompress   vp9_metadata
extract_extradata       mpeg2_metadata          vp9_raw_reorder
filter_units            mpeg4_unpack_bframes    vp9_superframe
h264_metadata           noise                   vp9_superframe_split
h264_mp4toannexb        null
h264_redundant_pps      opus_metadata

Enabled indevs:
alsa                    lavfi                   pulse
fbdev                   libdc1394               v4l2
jack                    openal                  xcbgrab
kmsgrab                 oss

Enabled outdevs:
alsa                    pulse                   xv
fbdev                   sdl2
oss                     v4l2

License: GPL version 3 or later

WARNING: Building with deprecated library libavresample
@nix { "action": "setPhase", "phase": "buildPhase" }
building
build flags: -j8 -l8 SHELL=/nix/store/1flh34xxg9q3fpc88xyp2qynxpkfg8py-bash-4.4-p23/bin/bash all tools/qt-faststart
GEN	libavutil/libavutil.version
GEN	libswscale/libswscale.version
GEN	libswresample/libswresample.version
GEN	libpostproc/libpostproc.version
GEN	libavresample/libavresample.version
GEN	libavcodec/libavcodec.version
GEN	libavformat/libavformat.version
GEN	libavfilter/libavfilter.version
GEN	libavdevice/libavdevice.version
CC	libavdevice/alldevices.o
CC	libavdevice/alsa.o
CC	libavdevice/alsa_dec.o
CC	libavdevice/alsa_enc.o
CC	libavdevice/avdevice.o
CC	libavdevice/fbdev_common.o
CC	libavdevice/fbdev_dec.o
CC	libavdevice/fbdev_enc.o
CC	libavdevice/jack.o
CC	libavdevice/kmsgrab.o
CC	libavdevice/lavfi.o
CC	libavdevice/libdc1394.o
CC	libavdevice/openal-dec.o
CC	libavdevice/oss.o
CC	libavdevice/oss_dec.o
CC	libavdevice/oss_enc.o
CC	libavdevice/pulse_audio_common.o
CC	libavdevice/pulse_audio_dec.o
CC	libavdevice/pulse_audio_enc.o
CC	libavdevice/reverse.o
CC	libavdevice/sdl2.o
CC	libavdevice/timefilter.o
CC	libavdevice/utils.o
CC	libavdevice/v4l2-common.o
CC	libavdevice/v4l2.o
CC	libavdevice/v4l2enc.o
CC	libavdevice/xcbgrab.o
CC	libavdevice/xv.o
CC	libavfilter/aeval.o
CC	libavfilter/af_acontrast.o
CC	libavfilter/af_acopy.o
CC	libavfilter/af_acrossover.o
CC	libavfilter/af_acrusher.o
CC	libavfilter/af_adeclick.o
CC	libavfilter/af_adelay.o
CC	libavfilter/af_adenorm.o
CC	libavfilter/af_aderivative.o
CC	libavfilter/af_aecho.o
CC	libavfilter/af_aemphasis.o
CC	libavfilter/af_aexciter.o
CC	libavfilter/af_afade.o
CC	libavfilter/af_afftdn.o
CC	libavfilter/af_afftfilt.o
CC	libavfilter/af_afir.o
CC	libavfilter/af_aformat.o
CC	libavfilter/af_afreqshift.o
CC	libavfilter/af_agate.o
CC	libavfilter/af_aiir.o
CC	libavfilter/af_alimiter.o
CC	libavfilter/af_amerge.o
CC	libavfilter/af_amix.o
CC	libavfilter/af_amultiply.o
CC	libavfilter/af_anequalizer.o
CC	libavfilter/af_anlmdn.o
CC	libavfilter/af_anlms.o
CC	libavfilter/af_anull.o
CC	libavfilter/af_apad.o
CC	libavfilter/af_aphaser.o
CC	libavfilter/af_apulsator.o
CC	libavfilter/af_aresample.o
CC	libavfilter/af_arnndn.o
CC	libavfilter/af_asetnsamples.o
CC	libavfilter/af_asetrate.o
CC	libavfilter/af_ashowinfo.o
CC	libavfilter/af_asoftclip.o
CC	libavfilter/af_astats.o
CC	libavfilter/af_asubboost.o
CC	libavfilter/af_asupercut.o
CC	libavfilter/af_atempo.o
CC	libavfilter/af_axcorrelate.o
CC	libavfilter/af_biquads.o
CC	libavfilter/af_bs2b.o
CC	libavfilter/af_channelmap.o
CC	libavfilter/af_channelsplit.o
CC	libavfilter/af_chorus.o
CC	libavfilter/af_compand.o
CC	libavfilter/af_compensationdelay.o
CC	libavfilter/af_crossfeed.o
CC	libavfilter/af_crystalizer.o
CC	libavfilter/af_dcshift.o
CC	libavfilter/af_deesser.o
CC	libavfilter/af_drmeter.o
CC	libavfilter/af_dynaudnorm.o
CC	libavfilter/af_earwax.o
CC	libavfilter/af_extrastereo.o
CC	libavfilter/af_firequalizer.o
CC	libavfilter/af_flanger.o
CC	libavfilter/af_haas.o
CC	libavfilter/af_hdcd.o
CC	libavfilter/af_headphone.o
CC	libavfilter/af_join.o
CC	libavfilter/af_ladspa.o
CC	libavfilter/af_loudnorm.o
CC	libavfilter/af_mcompand.o
CC	libavfilter/af_pan.o
CC	libavfilter/af_replaygain.o
CC	libavfilter/af_resample.o
CC	libavfilter/af_sidechaincompress.o
CC	libavfilter/af_silencedetect.o
CC	libavfilter/af_silenceremove.o
CC	libavfilter/af_sofalizer.o
CC	libavfilter/af_speechnorm.o
CC	libavfilter/af_stereotools.o
CC	libavfilter/af_stereowiden.o
[01m[Klibavfilter/af_resample.c:[m[K In function '[01m[Kinit[m[K':
[01m[Klibavfilter/af_resample.c:54:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_get_class[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   54 |     [01;35m[Kconst[m[K AVClass *avr_class = avresample_get_class();
      |     [01;35m[K^~~~~[m[K
In file included from [01m[Klibavfilter/af_resample.c:31[m[K:
[01m[K./libavresample/avresample.h:183:16:[m[K [01;36m[Knote: [m[Kdeclared here
  183 | const AVClass *[01;36m[Kavresample_get_class[m[K(void);
      |                [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavfilter/af_resample.c:[m[K In function '[01m[Kuninit[m[K':
[01m[Klibavfilter/af_resample.c:83:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_close[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   83 |         [01;35m[Kavresample_close[m[K(s->avr);
      |         [01;35m[K^~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavfilter/af_resample.c:31[m[K:
[01m[K./libavresample/avresample.h:245:6:[m[K [01;36m[Knote: [m[Kdeclared here
  245 | void [01;36m[Kavresample_close[m[K(AVAudioResampleContext *avr);
      |      [01;36m[K^~~~~~~~~~~~~~~~[m[K
[01m[Klibavfilter/af_resample.c:84:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_free[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   84 |         [01;35m[Kavresample_free[m[K(&s->avr);
      |         [01;35m[K^~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavfilter/af_resample.c:31[m[K:
[01m[K./libavresample/avresample.h:258:6:[m[K [01;36m[Knote: [m[Kdeclared here
  258 | void [01;36m[Kavresample_free[m[K(AVAudioResampleContext **avr);
      |      [01;36m[K^~~~~~~~~~~~~~~[m[K
[01m[Klibavfilter/af_resample.c:[m[K In function '[01m[Kconfig_output[m[K':
[01m[Klibavfilter/af_resample.c:127:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_close[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  127 |         [01;35m[Kavresample_close[m[K(s->avr);
      |         [01;35m[K^~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavfilter/af_resample.c:31[m[K:
[01m[K./libavresample/avresample.h:245:6:[m[K [01;36m[Knote: [m[Kdeclared here
  245 | void [01;36m[Kavresample_close[m[K(AVAudioResampleContext *avr);
      |      [01;36m[K^~~~~~~~~~~~~~~~[m[K
[01m[Klibavfilter/af_resample.c:128:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_free[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  128 |         [01;35m[Kavresample_free[m[K(&s->avr);
      |         [01;35m[K^~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavfilter/af_resample.c:31[m[K:
[01m[K./libavresample/avresample.h:258:6:[m[K [01;36m[Knote: [m[Kdeclared here
  258 | void [01;36m[Kavresample_free[m[K(AVAudioResampleContext **avr);
      |      [01;36m[K^~~~~~~~~~~~~~~[m[K
[01m[Klibavfilter/af_resample.c:140:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_alloc_context[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  140 |     [01;35m[Kif[m[K (!(s->avr = avresample_alloc_context()))
      |     [01;35m[K^~[m[K
In file included from [01m[Klibavfilter/af_resample.c:31[m[K:
[01m[K./libavresample/avresample.h:194:25:[m[K [01;36m[Knote: [m[Kdeclared here
  194 | AVAudioResampleContext *[01;36m[Kavresample_alloc_context[m[K(void);
      |                         [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavfilter/af_resample.c:161:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_open[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  161 |     [01;35m[Kif[m[K ((ret = avresample_open(s->avr)) < 0)
      |     [01;35m[K^~[m[K
In file included from [01m[Klibavfilter/af_resample.c:31[m[K:
[01m[K./libavresample/avresample.h:214:5:[m[K [01;36m[Knote: [m[Kdeclared here
  214 | int [01;36m[Kavresample_open[m[K(AVAudioResampleContext *avr);
      |     [01;36m[K^~~~~~~~~~~~~~~[m[K
[01m[Klibavfilter/af_resample.c:[m[K In function '[01m[Krequest_frame[m[K':
[01m[Klibavfilter/af_resample.c:199:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_get_out_samples[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  199 |         [01;35m[Kint[m[K nb_samples = avresample_get_out_samples(s->avr, 0);
      |         [01;35m[K^~~[m[K
In file included from [01m[Klibavfilter/af_resample.c:31[m[K:
[01m[K./libavresample/avresample.h:403:5:[m[K [01;36m[Knote: [m[Kdeclared here
  403 | int [01;36m[Kavresample_get_out_samples[m[K(AVAudioResampleContext *avr, int in_nb_samples);
      |     [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavfilter/af_resample.c:208:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_convert[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  208 |         [01;35m[Kret[m[K = avresample_convert(s->avr, frame->extended_data,
      |         [01;35m[K^~~[m[K
In file included from [01m[Klibavfilter/af_resample.c:31[m[K:
[01m[K./libavresample/avresample.h:451:5:[m[K [01;36m[Knote: [m[Kdeclared here
  451 | int [01;36m[Kavresample_convert[m[K(AVAudioResampleContext *avr, uint8_t **output,
      |     [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavfilter/af_resample.c:[m[K In function '[01m[Kfilter_frame[m[K':
[01m[Klibavfilter/af_resample.c:235:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_get_delay[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  235 |         [01;35m[Kdelay[m[K      = avresample_get_delay(s->avr);
      |         [01;35m[K^~~~~[m[K
In file included from [01m[Klibavfilter/af_resample.c:31[m[K:
[01m[K./libavresample/avresample.h:473:5:[m[K [01;36m[Knote: [m[Kdeclared here
  473 | int [01;36m[Kavresample_get_delay[m[K(AVAudioResampleContext *avr);
      |     [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavfilter/af_resample.c:236:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_get_out_samples[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  236 |         [01;35m[Knb_samples[m[K = avresample_get_out_samples(s->avr, in->nb_samples);
      |         [01;35m[K^~~~~~~~~~[m[K
In file included from [01m[Klibavfilter/af_resample.c:31[m[K:
[01m[K./libavresample/avresample.h:403:5:[m[K [01;36m[Knote: [m[Kdeclared here
  403 | int [01;36m[Kavresample_get_out_samples[m[K(AVAudioResampleContext *avr, int in_nb_samples);
      |     [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavfilter/af_resample.c:244:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_convert[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  244 |         [01;35m[Kret[m[K = avresample_convert(s->avr, out->extended_data, out->linesize[0],
      |         [01;35m[K^~~[m[K
In file included from [01m[Klibavfilter/af_resample.c:31[m[K:
[01m[K./libavresample/avresample.h:451:5:[m[K [01;36m[Knote: [m[Kdeclared here
  451 | int [01;36m[Kavresample_convert[m[K(AVAudioResampleContext *avr, uint8_t **output,
      |     [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavfilter/af_resample.c:253:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_available[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  253 |         [01;35m[Kav_assert0[m[K(!avresample_available(s->avr));
      |         [01;35m[K^~~~~~~~~~[m[K
In file included from [01m[Klibavfilter/af_resample.c:31[m[K:
[01m[K./libavresample/avresample.h:494:5:[m[K [01;36m[Knote: [m[Kdeclared here
  494 | int [01;36m[Kavresample_available[m[K(AVAudioResampleContext *avr);
      |     [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavfilter/af_resample.c:[m[K In function '[01m[Kresample_child_class_next[m[K':
[01m[Klibavfilter/af_resample.c:312:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_get_class[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  312 |     [01;35m[Kreturn[m[K prev ? NULL : avresample_get_class();
      |     [01;35m[K^~~~~~[m[K
In file included from [01m[Klibavfilter/af_resample.c:31[m[K:
[01m[K./libavresample/avresample.h:183:16:[m[K [01;36m[Knote: [m[Kdeclared here
  183 | const AVClass *[01;36m[Kavresample_get_class[m[K(void);
      |                [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavfilter/af_resample.c:[m[K In function '[01m[Kresample_child_class_iterate[m[K':
[01m[Klibavfilter/af_resample.c:318:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_get_class[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  318 |     [01;35m[Kconst[m[K AVClass *c = *iter ? NULL : avresample_get_class();
      |     [01;35m[K^~~~~[m[K
In file included from [01m[Klibavfilter/af_resample.c:31[m[K:
[01m[K./libavresample/avresample.h:183:16:[m[K [01;36m[Knote: [m[Kdeclared here
  183 | const AVClass *[01;36m[Kavresample_get_class[m[K(void);
      |                [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
CC	libavfilter/af_superequalizer.o
CC	libavfilter/af_surround.o
CC	libavfilter/af_tremolo.o
CC	libavfilter/af_vibrato.o
CC	libavfilter/af_volume.o
CC	libavfilter/af_volumedetect.o
CC	libavfilter/allfilters.o
CC	libavfilter/asink_anullsink.o
CC	libavfilter/asrc_afirsrc.o
CC	libavfilter/asrc_anoisesrc.o
CC	libavfilter/asrc_anullsrc.o
CC	libavfilter/asrc_hilbert.o
CC	libavfilter/asrc_sinc.o
CC	libavfilter/asrc_sine.o
CC	libavfilter/audio.o
CC	libavfilter/avf_abitscope.o
CC	libavfilter/avf_ahistogram.o
CC	libavfilter/avf_aphasemeter.o
CC	libavfilter/avf_avectorscope.o
CC	libavfilter/avf_concat.o
CC	libavfilter/avf_showcqt.o
CC	libavfilter/avf_showfreqs.o
CC	libavfilter/avf_showspatial.o
CC	libavfilter/avf_showspectrum.o
CC	libavfilter/avf_showvolume.o
CC	libavfilter/avf_showwaves.o
CC	libavfilter/avfilter.o
CC	libavfilter/avfiltergraph.o
CC	libavfilter/bbox.o
CC	libavfilter/boxblur.o
CC	libavfilter/buffersink.o
CC	libavfilter/buffersrc.o
CC	libavfilter/colorspace.o
CC	libavfilter/colorspacedsp.o
CC	libavfilter/dnn/dnn_backend_native.o
[01m[Klibavfilter/avfiltergraph.c:[m[K In function '[01m[Kavfilter_graph_free[m[K':
[01m[Klibavfilter/avfiltergraph.c:135:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kresample_lavr_opts[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  135 |     [01;35m[Kav_freep[m[K(&(*graph)->resample_lavr_opts);
      |     [01;35m[K^~~~~~~~[m[K
In file included from [01m[Klibavfilter/avfiltergraph.c:39[m[K:
[01m[Klibavfilter/avfilter.h:857:32:[m[K [01;36m[Knote: [m[Kdeclared here
  857 |     attribute_deprecated char *[01;36m[Kresample_lavr_opts[m[K;   ///< libavresample options to use for the auto-inserted resample filters
      |                                [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
CC	libavfilter/dnn/dnn_backend_native_layer_avgpool.o
CC	libavfilter/dnn/dnn_backend_native_layer_conv2d.o
CC	libavfilter/dnn/dnn_backend_native_layer_dense.o
CC	libavfilter/dnn/dnn_backend_native_layer_depth2space.o
CC	libavfilter/dnn/dnn_backend_native_layer_mathbinary.o
CC	libavfilter/dnn/dnn_backend_native_layer_mathunary.o
CC	libavfilter/dnn/dnn_backend_native_layer_maximum.o
CC	libavfilter/dnn/dnn_backend_native_layer_pad.o
CC	libavfilter/dnn/dnn_backend_native_layers.o
CC	libavfilter/dnn/dnn_interface.o
CC	libavfilter/dnn/dnn_io_proc.o
CC	libavfilter/dnn/queue.o
CC	libavfilter/dnn/safe_queue.o
CC	libavfilter/dnn_filter_common.o
CC	libavfilter/drawutils.o
CC	libavfilter/ebur128.o
CC	libavfilter/f_bench.o
CC	libavfilter/f_cue.o
CC	libavfilter/f_drawgraph.o
CC	libavfilter/f_ebur128.o
CC	libavfilter/f_graphmonitor.o
CC	libavfilter/f_interleave.o
CC	libavfilter/f_loop.o
CC	libavfilter/f_metadata.o
CC	libavfilter/f_perms.o
CC	libavfilter/f_realtime.o
CC	libavfilter/f_reverse.o
CC	libavfilter/f_select.o
CC	libavfilter/f_sendcmd.o
CC	libavfilter/f_sidedata.o
CC	libavfilter/f_streamselect.o
CC	libavfilter/f_zmq.o
CC	libavfilter/fifo.o
CC	libavfilter/formats.o
CC	libavfilter/framepool.o
CC	libavfilter/framequeue.o
CC	libavfilter/framesync.o
CC	libavfilter/generate_wave_table.o
CXX	libavfilter/glslang.o
CC	libavfilter/graphdump.o
CC	libavfilter/graphparser.o
[01m[Kcc1plus:[m[K [01;35m[Kwarning: [m[Kcommand-line option '[01m[K-Wdeclaration-after-statement[m[K' is valid for C/ObjC but not for C++
[01m[Kcc1plus:[m[K [01;35m[Kwarning: [m[Kcommand-line option '[01m[K-Wmissing-prototypes[m[K' is valid for C/ObjC but not for C++
[01m[Kcc1plus:[m[K [01;35m[Kwarning: [m[Kcommand-line option '[01m[K-Wno-pointer-to-int-cast[m[K' is valid for C/ObjC but not for C++
[01m[Kcc1plus:[m[K [01;35m[Kwarning: [m[Kcommand-line option '[01m[K-Wstrict-prototypes[m[K' is valid for C/ObjC but not for C++
[01m[Kcc1plus:[m[K [01;35m[Kwarning: [m[Kcommand-line option '[01m[K-Wno-pointer-sign[m[K' is valid for C/ObjC but not for C++
[01m[Kcc1plus:[m[K [01;35m[Kwarning: [m[K'[01m[K-Werror=[m[K' argument '[01m[K-Werror=implicit-function-declaration[m[K' is not valid for C++
[01m[Kcc1plus:[m[K [01;35m[Kwarning: [m[K'[01m[K-Werror=[m[K' argument '[01m[K-Werror=missing-prototypes[m[K' is not valid for C++
[01m[Kcc1plus:[m[K [01;35m[Kwarning: [m[Kcommand-line option '[01m[K-std=c11[m[K' is valid for C/ObjC but not for C++
CC	libavfilter/lavfutils.o
CC	libavfilter/log2_tab.o
CC	libavfilter/lswsutils.o
CC	libavfilter/motion_estimation.o
CC	libavfilter/pthread.o
CC	libavfilter/qp_table.o
CC	libavfilter/qsvvpp.o
CC	libavfilter/scale_eval.o
CC	libavfilter/scene_sad.o
CC	libavfilter/setpts.o
CC	libavfilter/settb.o
CC	libavfilter/split.o
CC	libavfilter/src_movie.o
CC	libavfilter/transform.o
CC	libavfilter/trim.o
CC	libavfilter/vaapi_vpp.o
CC	libavfilter/vaf_spectrumsynth.o
CC	libavfilter/vf_addroi.o
CC	libavfilter/vf_alphamerge.o
CC	libavfilter/vf_amplify.o
CC	libavfilter/vf_aspect.o
CC	libavfilter/vf_atadenoise.o
CC	libavfilter/vf_avgblur.o
CC	libavfilter/vf_avgblur_vulkan.o
CC	libavfilter/vf_bbox.o
CC	libavfilter/vf_bilateral.o
CC	libavfilter/vf_bitplanenoise.o
CC	libavfilter/vf_blackdetect.o
CC	libavfilter/vf_blackframe.o
CC	libavfilter/vf_blend.o
CC	libavfilter/vf_bm3d.o
CC	libavfilter/vf_boxblur.o
CC	libavfilter/vf_bwdif.o
CC	libavfilter/vf_cas.o
CC	libavfilter/vf_chromaber_vulkan.o
CC	libavfilter/vf_chromakey.o
CC	libavfilter/vf_chromanr.o
CC	libavfilter/vf_chromashift.o
CC	libavfilter/vf_ciescope.o
CC	libavfilter/vf_codecview.o
CC	libavfilter/vf_colorbalance.o
CC	libavfilter/vf_colorchannelmixer.o
CC	libavfilter/vf_colorconstancy.o
CC	libavfilter/vf_colorcontrast.o
CC	libavfilter/vf_colorcorrect.o
CC	libavfilter/vf_colorize.o
CC	libavfilter/vf_colorkey.o
CC	libavfilter/vf_colorlevels.o
CC	libavfilter/vf_colormatrix.o
CC	libavfilter/vf_colorspace.o
CC	libavfilter/vf_colortemperature.o
CC	libavfilter/vf_convolution.o
CC	libavfilter/vf_convolve.o
CC	libavfilter/vf_copy.o
CC	libavfilter/vf_cover_rect.o
CC	libavfilter/vf_crop.o
CC	libavfilter/vf_cropdetect.o
CC	libavfilter/vf_curves.o
CC	libavfilter/vf_datascope.o
CC	libavfilter/vf_dblur.o
CC	libavfilter/vf_dctdnoiz.o
CC	libavfilter/vf_deband.o
CC	libavfilter/vf_deblock.o
CC	libavfilter/vf_decimate.o
CC	libavfilter/vf_dedot.o
CC	libavfilter/vf_deflicker.o
CC	libavfilter/vf_deinterlace_qsv.o
CC	libavfilter/vf_deinterlace_vaapi.o
CC	libavfilter/vf_dejudder.o
CC	libavfilter/vf_delogo.o
CC	libavfilter/vf_derain.o
CC	libavfilter/vf_deshake.o
CC	libavfilter/vf_despill.o
CC	libavfilter/vf_detelecine.o
CC	libavfilter/vf_displace.o
CC	libavfilter/vf_dnn_processing.o
CC	libavfilter/vf_drawbox.o
CC	libavfilter/vf_drawtext.o
CC	libavfilter/vf_edgedetect.o
CC	libavfilter/vf_elbg.o
CC	libavfilter/vf_entropy.o
CC	libavfilter/vf_epx.o
CC	libavfilter/vf_eq.o
CC	libavfilter/vf_estdif.o
CC	libavfilter/vf_exposure.o
CC	libavfilter/vf_extractplanes.o
CC	libavfilter/vf_fade.o
CC	libavfilter/vf_fftdnoiz.o
CC	libavfilter/vf_fftfilt.o
CC	libavfilter/vf_field.o
CC	libavfilter/vf_fieldhint.o
CC	libavfilter/vf_fieldmatch.o
CC	libavfilter/vf_fieldorder.o
CC	libavfilter/vf_fillborders.o
CC	libavfilter/vf_find_rect.o
CC	libavfilter/vf_floodfill.o
CC	libavfilter/vf_format.o
CC	libavfilter/vf_fps.o
CC	libavfilter/vf_framepack.o
CC	libavfilter/vf_framerate.o
CC	libavfilter/vf_framestep.o
CC	libavfilter/vf_freezedetect.o
CC	libavfilter/vf_freezeframes.o
CC	libavfilter/vf_frei0r.o
CC	libavfilter/vf_fspp.o
CC	libavfilter/vf_gblur.o
CC	libavfilter/vf_geq.o
CC	libavfilter/vf_gradfun.o
CC	libavfilter/vf_hflip.o
CC	libavfilter/vf_histeq.o
CC	libavfilter/vf_histogram.o
CC	libavfilter/vf_hqdn3d.o
CC	libavfilter/vf_hqx.o
CC	libavfilter/vf_hue.o
CC	libavfilter/vf_hwdownload.o
CC	libavfilter/vf_hwmap.o
CC	libavfilter/vf_hwupload.o
CC	libavfilter/vf_hwupload_cuda.o
CC	libavfilter/vf_hysteresis.o
CC	libavfilter/vf_identity.o
CC	libavfilter/vf_idet.o
CC	libavfilter/vf_il.o
CC	libavfilter/vf_kerndeint.o
CC	libavfilter/vf_lagfun.o
CC	libavfilter/vf_lenscorrection.o
CC	libavfilter/vf_libvmaf.o
CC	libavfilter/vf_limiter.o
CC	libavfilter/vf_lumakey.o
CC	libavfilter/vf_lut.o
CC	libavfilter/vf_lut2.o
CC	libavfilter/vf_lut3d.o
CC	libavfilter/vf_maskedclamp.o
CC	libavfilter/vf_maskedmerge.o
[01m[Klibavfilter/vf_libvmaf.c:[m[K In function '[01m[Kcompute_vmaf_score[m[K':
[01m[Klibavfilter/vf_libvmaf.c:172:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kcompute_vmaf[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  172 |     [01;35m[Ks[m[K->error = compute_vmaf(&s->vmaf_score, format, s->width, s->height,
      |     [01;35m[K^[m[K
In file included from [01m[K/nix/store/kpcis4p27gjb1pbiiav462azy9brnyk8-libvmaf-2.2.0-dev/include/libvmaf/libvmaf.h:25[m[K,
                 from [01m[Klibavfilter/vf_libvmaf.c:28[m[K:
[01m[K/nix/store/kpcis4p27gjb1pbiiav462azy9brnyk8-libvmaf-2.2.0-dev/include/libvmaf/compute_vmaf.h:66:5:[m[K [01;36m[Knote: [m[Kdeclared here
   66 | int [01;36m[Kcompute_vmaf[m[K(double* vmaf_score, char* fmt, int width, int height, int (*read_frame)(float *ref_data, float *main_data, float *temp_data, int stride_byte, void *user_data),
      |     [01;36m[K^~~~~~~~~~~~[m[K
CC	libavfilter/vf_maskedminmax.o
CC	libavfilter/vf_maskedthreshold.o
CC	libavfilter/vf_maskfun.o
CC	libavfilter/vf_mcdeint.o
CC	libavfilter/vf_median.o
CC	libavfilter/vf_mergeplanes.o
CC	libavfilter/vf_mestimate.o
CC	libavfilter/vf_midequalizer.o
CC	libavfilter/vf_minterpolate.o
CC	libavfilter/vf_misc_vaapi.o
[01m[Klibavfilter/vf_mcdeint.c:[m[K In function '[01m[Kfilter_frame[m[K':
[01m[Klibavfilter/vf_mcdeint.c:192:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavcodec_encode_video2[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  192 |     [01;35m[Kret[m[K = avcodec_encode_video2(mcdeint->enc_ctx, pkt, inpic, &got_frame);
      |     [01;35m[K^~~[m[K
In file included from [01m[Klibavfilter/vf_mcdeint.c:54[m[K:
[01m[K./libavcodec/avcodec.h:3729:5:[m[K [01;36m[Knote: [m[Kdeclared here
 3729 | int [01;36m[Kavcodec_encode_video2[m[K(AVCodecContext *avctx, AVPacket *avpkt,
      |     [01;36m[K^~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavfilter/vf_mcdeint.c:196:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kcoded_frame[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  196 |     [01;35m[Kframe_dec[m[K = mcdeint->enc_ctx->coded_frame;
      |     [01;35m[K^~~~~~~~~[m[K
In file included from [01m[Klibavfilter/vf_mcdeint.c:54[m[K:
[01m[K./libavcodec/avcodec.h:1764:35:[m[K [01;36m[Knote: [m[Kdeclared here
 1764 |     attribute_deprecated AVFrame *[01;36m[Kcoded_frame[m[K;
      |                                   [01;36m[K^~~~~~~~~~~[m[K
CC	libavfilter/vf_mix.o
CC	libavfilter/vf_monochrome.o
CC	libavfilter/vf_mpdecimate.o
CC	libavfilter/vf_neighbor.o
CC	libavfilter/vf_nlmeans.o
CC	libavfilter/vf_nnedi.o
CC	libavfilter/vf_noise.o
CC	libavfilter/vf_normalize.o
CC	libavfilter/vf_null.o
CC	libavfilter/vf_overlay.o
CC	libavfilter/vf_overlay_qsv.o
CC	libavfilter/vf_overlay_vulkan.o
CC	libavfilter/vf_owdenoise.o
CC	libavfilter/vf_pad.o
CC	libavfilter/vf_palettegen.o
CC	libavfilter/vf_paletteuse.o
CC	libavfilter/vf_perspective.o
CC	libavfilter/vf_phase.o
CC	libavfilter/vf_photosensitivity.o
CC	libavfilter/vf_pixdesctest.o
CC	libavfilter/vf_pp.o
CC	libavfilter/vf_pp7.o
CC	libavfilter/vf_premultiply.o
CC	libavfilter/vf_procamp_vaapi.o
CC	libavfilter/vf_pseudocolor.o
CC	libavfilter/vf_psnr.o
CC	libavfilter/vf_pullup.o
CC	libavfilter/vf_qp.o
CC	libavfilter/vf_random.o
CC	libavfilter/vf_readeia608.o
CC	libavfilter/vf_readvitc.o
CC	libavfilter/vf_remap.o
CC	libavfilter/vf_removegrain.o
CC	libavfilter/vf_removelogo.o
CC	libavfilter/vf_repeatfields.o
CC	libavfilter/vf_rotate.o
CC	libavfilter/vf_sab.o
CC	libavfilter/vf_scale.o
CC	libavfilter/vf_scale_qsv.o
CC	libavfilter/vf_scale_vaapi.o
CC	libavfilter/vf_scale_vulkan.o
CC	libavfilter/vf_scdet.o
CC	libavfilter/vf_scroll.o
CC	libavfilter/vf_selectivecolor.o
CC	libavfilter/vf_separatefields.o
CC	libavfilter/vf_setparams.o
In file included from [01m[K./libavutil/common.h:605[m[K,
                 from [01m[K./libavutil/avutil.h:296[m[K,
                 from [01m[Klibavfilter/avfilter.h:41[m[K,
                 from [01m[Klibavfilter/vf_scale.c:29[m[K:
[01m[Klibavfilter/vf_scale.c:[m[K In function '[01m[Kscale_slice[m[K':
[01m[Klibavfilter/vf_scale.c:638:65:[m[K [01;35m[Kwarning: [m[K'[01m[K*[m[K' in boolean context, suggest '[01m[K&&[m[K' instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-in-bool-context-Wint-in-bool-context]8;;[m[K]
  638 |          in[i] = FF_PTR_ADD(cur_pic->data[i], ((y>>vsub)+field) * cur_pic->linesize[i]);
[01m[K./libavutil/internal.h:105:32:[m[K [01;36m[Knote: [m[Kin definition of macro '[01m[KFF_PTR_ADD[m[K'
  105 | #define FF_PTR_ADD(ptr, off) (([01;36m[Koff[m[K) ? (ptr) + (off) : (ptr))
      |                                [01;36m[K^~~[m[K
[01m[Klibavfilter/vf_scale.c:639:65:[m[K [01;35m[Kwarning: [m[K'[01m[K*[m[K' in boolean context, suggest '[01m[K&&[m[K' instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wint-in-bool-context-Wint-in-bool-context]8;;[m[K]
  639 |         out[i] = FF_PTR_ADD(out_buf->data[i],            field  * out_buf->linesize[i]);
[01m[K./libavutil/internal.h:105:32:[m[K [01;36m[Knote: [m[Kin definition of macro '[01m[KFF_PTR_ADD[m[K'
  105 | #define FF_PTR_ADD(ptr, off) (([01;36m[Koff[m[K) ? (ptr) + (off) : (ptr))
      |                                [01;36m[K^~~[m[K
CC	libavfilter/vf_shear.o
CC	libavfilter/vf_showinfo.o
CC	libavfilter/vf_showpalette.o
CC	libavfilter/vf_shuffleframes.o
CC	libavfilter/vf_shufflepixels.o
CC	libavfilter/vf_shuffleplanes.o
CC	libavfilter/vf_signalstats.o
CC	libavfilter/vf_signature.o
CC	libavfilter/vf_smartblur.o
CC	libavfilter/vf_spp.o
CC	libavfilter/vf_sr.o
CC	libavfilter/vf_ssim.o
CC	libavfilter/vf_stack.o
CC	libavfilter/vf_stereo3d.o
CC	libavfilter/vf_subtitles.o
CC	libavfilter/vf_super2xsai.o
CC	libavfilter/vf_swaprect.o
CC	libavfilter/vf_swapuv.o
CC	libavfilter/vf_telecine.o
CC	libavfilter/vf_threshold.o
CC	libavfilter/vf_thumbnail.o
CC	libavfilter/vf_tile.o
[01m[Klibavfilter/vf_subtitles.c:[m[K In function '[01m[Kconfig_input[m[K':
[01m[Klibavfilter/vf_subtitles.c:149:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kass_set_aspect_ratio[m[K' is deprecated: use 'ass_set_pixel_aspect' instead [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  149 |         [01;35m[Kass_set_aspect_ratio[m[K(ass->renderer, (double)inlink->w / inlink->h,
      |         [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavfilter/vf_subtitles.c:30[m[K:
[01m[K/nix/store/xlz1wfd3jxhfy5mrdyg3ihi2w2779s8w-libass-0.15.1/include/ass/ass.h:421:59:[m[K [01;36m[Knote: [m[Kdeclared here
  421 | ASS_DEPRECATED("use 'ass_set_pixel_aspect' instead") void [01;36m[Kass_set_aspect_ratio[m[K(ASS_Renderer *priv, double dar, double sar);
      |                                                           [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
CC	libavfilter/vf_tinterlace.o
CC	libavfilter/vf_tmidequalizer.o
CC	libavfilter/vf_tonemap.o
CC	libavfilter/vf_tonemap_vaapi.o
CC	libavfilter/vf_tpad.o
CC	libavfilter/vf_transpose.o
CC	libavfilter/vf_transpose_vaapi.o
CC	libavfilter/vf_unsharp.o
CC	libavfilter/vf_untile.o
CC	libavfilter/vf_uspp.o
CC	libavfilter/vf_v360.o
CC	libavfilter/vf_vaguedenoiser.o
CC	libavfilter/vf_vectorscope.o
CC	libavfilter/vf_vflip.o
CC	libavfilter/vf_vfrdet.o
CC	libavfilter/vf_vibrance.o
CC	libavfilter/vf_vidstabdetect.o
[01m[Klibavfilter/vf_uspp.c:[m[K In function '[01m[Kfilter[m[K':
[01m[Klibavfilter/vf_uspp.c:256:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kavcodec_encode_video2[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  256 |         [01;35m[Kret[m[K = avcodec_encode_video2(p->avctx_enc[i], pkt, p->frame, &got_pkt_ptr);
      |         [01;35m[K^~~[m[K
In file included from [01m[Klibavfilter/internal.h:35[m[K,
                 from [01m[Klibavfilter/vf_uspp.c:35[m[K:
[01m[K./libavcodec/avcodec.h:3729:5:[m[K [01;36m[Knote: [m[Kdeclared here
 3729 | int [01;36m[Kavcodec_encode_video2[m[K(AVCodecContext *avctx, AVPacket *avpkt,
      |     [01;36m[K^~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavfilter/vf_uspp.c:263:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kcoded_frame[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  263 |         [01;35m[Kp[m[K->frame_dec = p->avctx_enc[i]->coded_frame;
      |         [01;35m[K^[m[K
In file included from [01m[Klibavfilter/internal.h:35[m[K,
                 from [01m[Klibavfilter/vf_uspp.c:35[m[K:
[01m[K./libavcodec/avcodec.h:1764:35:[m[K [01;36m[Knote: [m[Kdeclared here
 1764 |     attribute_deprecated AVFrame *[01;36m[Kcoded_frame[m[K;
      |                                   [01;36m[K^~~~~~~~~~~[m[K
CC	libavfilter/vf_vidstabtransform.o
CC	libavfilter/vf_vif.o
CC	libavfilter/vf_vignette.o
CC	libavfilter/vf_vmafmotion.o
CC	libavfilter/vf_vpp_qsv.o
CC	libavfilter/vf_w3fdif.o
CC	libavfilter/vf_waveform.o
CC	libavfilter/vf_weave.o
CC	libavfilter/vf_xbr.o
CC	libavfilter/vf_xfade.o
CC	libavfilter/vf_xmedian.o
CC	libavfilter/vf_yadif.o
CC	libavfilter/vf_yaepblur.o
CC	libavfilter/vf_zoompan.o
CC	libavfilter/video.o
CC	libavfilter/vidstabutils.o
CC	libavfilter/vsink_nullsink.o
CC	libavfilter/vsrc_cellauto.o
CC	libavfilter/vsrc_gradients.o
CC	libavfilter/vsrc_life.o
CC	libavfilter/vsrc_mandelbrot.o
CC	libavfilter/vsrc_mptestsrc.o
CC	libavfilter/vsrc_sierpinski.o
CC	libavfilter/vsrc_testsrc.o
CC	libavfilter/vulkan.o
CC	libavfilter/x86/af_afir_init.o
X86ASM	libavfilter/x86/af_afir.o
CC	libavfilter/x86/af_anlmdn_init.o
X86ASM	libavfilter/x86/af_anlmdn.o
STRIP	libavfilter/x86/af_afir.o
skipping strip -x libavfilter/x86/af_afir.o
STRIP	libavfilter/x86/af_anlmdn.o
skipping strip -x libavfilter/x86/af_anlmdn.o
CC	libavfilter/x86/af_volume_init.o
CC	libavfilter/x86/avf_showcqt_init.o
X86ASM	libavfilter/x86/af_volume.o
STRIP	libavfilter/x86/af_volume.o
skipping strip -x libavfilter/x86/af_volume.o
X86ASM	libavfilter/x86/avf_showcqt.o
STRIP	libavfilter/x86/avf_showcqt.o
skipping strip -x libavfilter/x86/avf_showcqt.o
CC	libavfilter/x86/colorspacedsp_init.o
CC	libavfilter/x86/scene_sad_init.o
CC	libavfilter/x86/vf_atadenoise_init.o
X86ASM	libavfilter/x86/scene_sad.o
STRIP	libavfilter/x86/scene_sad.o
skipping strip -x libavfilter/x86/scene_sad.o
CC	libavfilter/x86/vf_blend_init.o
X86ASM	libavfilter/x86/vf_atadenoise.o
CC	libavfilter/x86/vf_bwdif_init.o
STRIP	libavfilter/x86/vf_atadenoise.o
skipping strip -x libavfilter/x86/vf_atadenoise.o
X86ASM	libavfilter/x86/vf_convolution.o
STRIP	libavfilter/x86/vf_convolution.o
skipping strip -x libavfilter/x86/vf_convolution.o
CC	libavfilter/x86/vf_convolution_init.o
X86ASM	libavfilter/x86/vf_bwdif.o
X86ASM	libavfilter/x86/vf_blend.o
CC	libavfilter/x86/vf_eq_init.o
X86ASM	libavfilter/x86/vf_eq.o
STRIP	libavfilter/x86/vf_eq.o
skipping strip -x libavfilter/x86/vf_eq.o
CC	libavfilter/x86/vf_framerate_init.o
X86ASM	libavfilter/x86/vf_framerate.o
STRIP	libavfilter/x86/vf_bwdif.o
skipping strip -x libavfilter/x86/vf_bwdif.o
CC	libavfilter/x86/vf_fspp_init.o
STRIP	libavfilter/x86/vf_framerate.o
skipping strip -x libavfilter/x86/vf_framerate.o
CC	libavfilter/x86/vf_gblur_init.o
X86ASM	libavfilter/x86/vf_gblur.o
X86ASM	libavfilter/x86/vf_fspp.o
STRIP	libavfilter/x86/vf_blend.o
skipping strip -x libavfilter/x86/vf_blend.o
STRIP	libavfilter/x86/vf_gblur.o
skipping strip -x libavfilter/x86/vf_gblur.o
CC	libavfilter/x86/vf_gradfun_init.o
X86ASM	libavfilter/x86/vf_gradfun.o
X86ASM	libavfilter/x86/vf_hflip.o
STRIP	libavfilter/x86/vf_gradfun.o
skipping strip -x libavfilter/x86/vf_gradfun.o
CC	libavfilter/x86/vf_hflip_init.o
STRIP	libavfilter/x86/vf_fspp.o
skipping strip -x libavfilter/x86/vf_fspp.o
CC	libavfilter/x86/vf_hqdn3d_init.o
STRIP	libavfilter/x86/vf_hflip.o
skipping strip -x libavfilter/x86/vf_hflip.o
X86ASM	libavfilter/x86/colorspacedsp.o
X86ASM	libavfilter/x86/vf_hqdn3d.o
X86ASM	libavfilter/x86/vf_idet.o
STRIP	libavfilter/x86/vf_hqdn3d.o
skipping strip -x libavfilter/x86/vf_hqdn3d.o
CC	libavfilter/x86/vf_idet_init.o
STRIP	libavfilter/x86/vf_idet.o
skipping strip -x libavfilter/x86/vf_idet.o
CC	libavfilter/x86/vf_limiter_init.o
X86ASM	libavfilter/x86/vf_limiter.o
X86ASM	libavfilter/x86/vf_interlace.o
STRIP	libavfilter/x86/vf_limiter.o
skipping strip -x libavfilter/x86/vf_limiter.o
X86ASM	libavfilter/x86/vf_maskedclamp.o
CC	libavfilter/x86/vf_maskedclamp_init.o
STRIP	libavfilter/x86/vf_interlace.o
skipping strip -x libavfilter/x86/vf_interlace.o
CC	libavfilter/x86/vf_maskedmerge_init.o
STRIP	libavfilter/x86/vf_maskedclamp.o
skipping strip -x libavfilter/x86/vf_maskedclamp.o
CC	libavfilter/x86/vf_noise.o
X86ASM	libavfilter/x86/vf_maskedmerge.o
STRIP	libavfilter/x86/vf_maskedmerge.o
skipping strip -x libavfilter/x86/vf_maskedmerge.o
CC	libavfilter/x86/vf_overlay_init.o
X86ASM	libavfilter/x86/vf_overlay.o
X86ASM	libavfilter/x86/vf_pp7.o
STRIP	libavfilter/x86/vf_overlay.o
skipping strip -x libavfilter/x86/vf_overlay.o
CC	libavfilter/x86/vf_pp7_init.o
STRIP	libavfilter/x86/vf_pp7.o
skipping strip -x libavfilter/x86/vf_pp7.o
CC	libavfilter/x86/vf_psnr_init.o
X86ASM	libavfilter/x86/vf_psnr.o
STRIP	libavfilter/x86/vf_psnr.o
skipping strip -x libavfilter/x86/vf_psnr.o
X86ASM	libavfilter/x86/vf_pullup.o
CC	libavfilter/x86/vf_pullup_init.o
STRIP	libavfilter/x86/vf_pullup.o
skipping strip -x libavfilter/x86/vf_pullup.o
CC	libavfilter/x86/vf_removegrain_init.o
CC	libavfilter/x86/vf_spp.o
CC	libavfilter/x86/vf_ssim_init.o
X86ASM	libavfilter/x86/vf_ssim.o
STRIP	libavfilter/x86/vf_ssim.o
skipping strip -x libavfilter/x86/vf_ssim.o
CC	libavfilter/x86/vf_stereo3d_init.o
X86ASM	libavfilter/x86/vf_stereo3d.o
X86ASM	libavfilter/x86/vf_removegrain.o
STRIP	libavfilter/x86/vf_stereo3d.o
skipping strip -x libavfilter/x86/vf_stereo3d.o
CC	libavfilter/x86/vf_threshold_init.o
X86ASM	libavfilter/x86/vf_threshold.o
CC	libavfilter/x86/vf_tinterlace_init.o
STRIP	libavfilter/x86/vf_threshold.o
skipping strip -x libavfilter/x86/vf_threshold.o
CC	libavfilter/x86/vf_transpose_init.o
X86ASM	libavfilter/x86/vf_transpose.o
CC	libavfilter/x86/vf_v360_init.o
STRIP	libavfilter/x86/vf_transpose.o
skipping strip -x libavfilter/x86/vf_transpose.o
X86ASM	libavfilter/x86/vf_v360.o
STRIP	libavfilter/x86/colorspacedsp.o
skipping strip -x libavfilter/x86/colorspacedsp.o
CC	libavfilter/x86/vf_w3fdif_init.o
X86ASM	libavfilter/x86/vf_w3fdif.o
STRIP	libavfilter/x86/vf_v360.o
skipping strip -x libavfilter/x86/vf_v360.o
STRIP	libavfilter/x86/vf_removegrain.o
skipping strip -x libavfilter/x86/vf_removegrain.o
CC	libavfilter/x86/vf_yadif_init.o
STRIP	libavfilter/x86/vf_w3fdif.o
skipping strip -x libavfilter/x86/vf_w3fdif.o
CC	libavfilter/yadif_common.o
X86ASM	libavfilter/x86/vf_yadif.o
CC	libswscale/alphablend.o
X86ASM	libavfilter/x86/yadif-10.o
CC	libswscale/gamma.o
CC	libswscale/hscale.o
STRIP	libavfilter/x86/vf_yadif.o
skipping strip -x libavfilter/x86/vf_yadif.o
CC	libswscale/hscale_fast_bilinear.o
CC	libswscale/input.o
STRIP	libavfilter/x86/yadif-10.o
skipping strip -x libavfilter/x86/yadif-10.o
CC	libswscale/log2_tab.o
X86ASM	libavfilter/x86/yadif-16.o
CC	libswscale/options.o
CC	libswscale/output.o
CC	libswscale/rgb2rgb.o
CC	libswscale/slice.o
CC	libswscale/swscale.o
STRIP	libavfilter/x86/yadif-16.o
skipping strip -x libavfilter/x86/yadif-16.o
CC	libswscale/swscale_unscaled.o
CC	libswscale/utils.o
CC	libswscale/vscale.o
CC	libswscale/x86/hscale_fast_bilinear_simd.o
CC	libswscale/x86/rgb2rgb.o
X86ASM	libswscale/x86/input.o
X86ASM	libswscale/x86/output.o
X86ASM	libswscale/x86/rgb_2_rgb.o
STRIP	libswscale/x86/rgb_2_rgb.o
skipping strip -x libswscale/x86/rgb_2_rgb.o
CC	libswscale/x86/swscale.o
CC	libswscale/x86/yuv2rgb.o
STRIP	libswscale/x86/input.o
skipping strip -x libswscale/x86/input.o
STRIP	libswscale/x86/output.o
skipping strip -x libswscale/x86/output.o
X86ASM	libswscale/x86/yuv2yuvX.o
STRIP	libswscale/x86/yuv2yuvX.o
skipping strip -x libswscale/x86/yuv2yuvX.o
CC	libswscale/yuv2rgb.o
CC	libavutil/adler32.o
X86ASM	libswscale/x86/yuv_2_rgb.o
CC	libavutil/aes.o
CC	libavutil/aes_ctr.o
CC	libavutil/audio_fifo.o
CC	libavutil/avsscanf.o
X86ASM	libswscale/x86/scale.o
STRIP	libswscale/x86/yuv_2_rgb.o
skipping strip -x libswscale/x86/yuv_2_rgb.o
CC	libavutil/avstring.o
CC	libavutil/base64.o
CC	libavutil/blowfish.o
CC	libavutil/bprint.o
CC	libavutil/buffer.o
CC	libavutil/camellia.o
CC	libavutil/cast5.o
CC	libavutil/channel_layout.o
CC	libavutil/color_utils.o
CC	libavutil/cpu.o
CC	libavutil/crc.o
CC	libavutil/des.o
STRIP	libswscale/x86/scale.o
skipping strip -x libswscale/x86/scale.o
CC	libavutil/dict.o
CC	libavutil/display.o
CC	libavutil/dovi_meta.o
CC	libavutil/downmix_info.o
CC	libavutil/encryption_info.o
CC	libavutil/error.o
CC	libavutil/eval.o
CC	libavutil/fifo.o
CC	libavutil/file.o
CC	libavutil/file_open.o
CC	libavutil/film_grain_params.o
CC	libavutil/fixed_dsp.o
CC	libavutil/float_dsp.o
CC	libavutil/frame.o
CC	libavutil/hash.o
CC	libavutil/hdr_dynamic_metadata.o
CC	libavutil/hmac.o
CC	libavutil/hwcontext.o
CC	libavutil/hwcontext_cuda.o
CC	libavutil/hwcontext_drm.o
CC	libavutil/hwcontext_qsv.o
CC	libavutil/hwcontext_vaapi.o
CC	libavutil/hwcontext_vdpau.o
CC	libavutil/hwcontext_vulkan.o
CC	libavutil/imgutils.o
CC	libavutil/integer.o
CC	libavutil/intmath.o
CC	libavutil/lfg.o
CC	libavutil/lls.o
CC	libavutil/log.o
CC	libavutil/log2_tab.o
CC	libavutil/lzo.o
CC	libavutil/mastering_display_metadata.o
CC	libavutil/mathematics.o
CC	libavutil/md5.o
CC	libavutil/mem.o
CC	libavutil/murmur3.o
CC	libavutil/opt.o
CC	libavutil/parseutils.o
CC	libavutil/pixdesc.o
CC	libavutil/pixelutils.o
CC	libavutil/random_seed.o
CC	libavutil/rational.o
CC	libavutil/rc4.o
CC	libavutil/reverse.o
CC	libavutil/ripemd.o
[01m[Klibavutil/opt.c:[m[K In function '[01m[Kav_opt_child_class_iterate[m[K':
[01m[Klibavutil/opt.c:1738:15:[m[K [01;35m[Kwarning: [m[Kassignment discards '[01m[Kconst[m[K' qualifier from pointer target type [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers]8;;[m[K]
 1738 |         *iter [01;35m[K=[m[K parent->child_class_next(*iter);
      |               [01;35m[K^[m[K
CC	libavutil/samplefmt.o
CC	libavutil/sha.o
CC	libavutil/sha512.o
CC	libavutil/slicethread.o
CC	libavutil/spherical.o
CC	libavutil/stereo3d.o
CC	libavutil/tea.o
CC	libavutil/threadmessage.o
CC	libavutil/time.o
CC	libavutil/timecode.o
CC	libavutil/tree.o
CC	libavutil/twofish.o
CC	libavutil/tx.o
CC	libavutil/tx_double.o
CC	libavutil/tx_float.o
CC	libavutil/tx_int32.o
CC	libavutil/utils.o
CC	libavutil/video_enc_params.o
CC	libavutil/x86/cpu.o
X86ASM	libavutil/x86/cpuid.o
STRIP	libavutil/x86/cpuid.o
skipping strip -x libavutil/x86/cpuid.o
CC	libavutil/x86/fixed_dsp_init.o
X86ASM	libavutil/x86/fixed_dsp.o
STRIP	libavutil/x86/fixed_dsp.o
skipping strip -x libavutil/x86/fixed_dsp.o
CC	libavutil/x86/float_dsp_init.o
CC	libavutil/x86/imgutils_init.o
X86ASM	libavutil/x86/imgutils.o
X86ASM	libavutil/x86/float_dsp.o
X86ASM	libavutil/x86/lls.o
STRIP	libavutil/x86/imgutils.o
skipping strip -x libavutil/x86/imgutils.o
CC	libavutil/x86/lls_init.o
CC	libavutil/x86/pixelutils_init.o
STRIP	libavutil/x86/lls.o
skipping strip -x libavutil/x86/lls.o
CC	libavutil/xga_font_data.o
CC	libavutil/xtea.o
STRIP	libavutil/x86/float_dsp.o
skipping strip -x libavutil/x86/float_dsp.o
CC	libpostproc/postprocess.o
CC	libavformat/3dostr.o
X86ASM	libavutil/x86/pixelutils.o
CC	libavformat/4xm.o
STRIP	libavutil/x86/pixelutils.o
skipping strip -x libavutil/x86/pixelutils.o
CC	libavformat/a64.o
CC	libavformat/aacdec.o
CC	libavformat/aadec.o
CC	libavformat/aaxdec.o
CC	libavformat/ac3dec.o
CC	libavformat/acedec.o
CC	libavformat/acm.o
CC	libavformat/act.o
CC	libavformat/adp.o
CC	libavformat/ads.o
CC	libavformat/adtsenc.o
CC	libavformat/adxdec.o
CC	libavformat/aea.o
CC	libavformat/afc.o
CC	libavformat/aiff.o
CC	libavformat/aiffdec.o
CC	libavformat/aiffenc.o
CC	libavformat/aixdec.o
CC	libavformat/allformats.o
CC	libavformat/alp.o
CC	libavformat/amr.o
CC	libavformat/amvenc.o
CC	libavformat/anm.o
CC	libavformat/apc.o
CC	libavformat/ape.o
CC	libavformat/apetag.o
CC	libavformat/apm.o
CC	libavformat/apngdec.o
CC	libavformat/apngenc.o
CC	libavformat/aptxdec.o
CC	libavformat/aqtitledec.o
CC	libavformat/argo_asf.o
CC	libavformat/argo_brp.o
CC	libavformat/asf.o
CC	libavformat/asfcrypt.o
CC	libavformat/asfdec_f.o
CC	libavformat/asfdec_o.o
CC	libavformat/asfenc.o
CC	libavformat/assdec.o
CC	libavformat/assenc.o
CC	libavformat/ast.o
CC	libavformat/astdec.o
CC	libavformat/astenc.o
CC	libavformat/async.o
CC	libavformat/au.o
CC	libavformat/av1.o
CC	libavformat/av1dec.o
CC	libavformat/avc.o
CC	libavformat/avidec.o
CC	libavformat/avienc.o
CC	libavformat/avio.o
CC	libavformat/aviobuf.o
CC	libavformat/avlanguage.o
CC	libavformat/avr.o
CC	libavformat/avs.o
CC	libavformat/avs2dec.o
CC	libavformat/avs3dec.o
CC	libavformat/bethsoftvid.o
CC	libavformat/bfi.o
CC	libavformat/bink.o
CC	libavformat/binka.o
CC	libavformat/bintext.o
CC	libavformat/bit.o
CC	libavformat/bluray.o
CC	libavformat/bmv.o
CC	libavformat/boadec.o
CC	libavformat/brstm.o
CC	libavformat/c93.o
CC	libavformat/cache.o
CC	libavformat/caf.o
CC	libavformat/cafdec.o
CC	libavformat/cafenc.o
CC	libavformat/cavsvideodec.o
CC	libavformat/cdg.o
CC	libavformat/cdxl.o
CC	libavformat/cinedec.o
CC	libavformat/codec2.o
CC	libavformat/concat.o
CC	libavformat/concatdec.o
CC	libavformat/crcenc.o
CC	libavformat/crypto.o
CC	libavformat/dash.o
CC	libavformat/dashenc.o
CC	libavformat/data_uri.o
CC	libavformat/dauddec.o
CC	libavformat/daudenc.o
CC	libavformat/dcstr.o
CC	libavformat/derf.o
CC	libavformat/dfa.o
CC	libavformat/dhav.o
CC	libavformat/diracdec.o
CC	libavformat/dnxhddec.o
CC	libavformat/dsfdec.o
CC	libavformat/dsicin.o
CC	libavformat/dss.o
CC	libavformat/dtsdec.o
CC	libavformat/dtshddec.o
CC	libavformat/dump.o
CC	libavformat/dv.o
CC	libavformat/dvbsub.o
CC	libavformat/dvbtxt.o
CC	libavformat/dvenc.o
CC	libavformat/dxa.o
CC	libavformat/eacdata.o
CC	libavformat/electronicarts.o
CC	libavformat/epafdec.o
[01m[Klibavformat/dv.c:[m[K In function '[01m[Kdv_extract_audio_info[m[K':
[01m[Klibavformat/dv.c:264:13:[m[K [01;35m[Kwarning: [m[K'[01m[Kav_init_packet[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  264 |             [01;35m[Kav_init_packet[m[K(&c->audio_pkt[i]);
      |             [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavcodec/bsf.h:30[m[K,
                 from [01m[K./libavcodec/avcodec.h:44[m[K,
                 from [01m[Klibavformat/avformat.h:312[m[K,
                 from [01m[Klibavformat/dv.c:32[m[K:
[01m[K./libavcodec/packet.h:488:6:[m[K [01;36m[Knote: [m[Kdeclared here
  488 | void [01;36m[Kav_init_packet[m[K(AVPacket *pkt);
      |      [01;36m[K^~~~~~~~~~~~~~[m[K
[01m[Klibavformat/dv.c:[m[K In function '[01m[Kavpriv_dv_produce_packet[m[K':
[01m[Klibavformat/dv.c:407:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kav_init_packet[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  407 |     [01;35m[Kav_init_packet[m[K(pkt);
      |     [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavcodec/bsf.h:30[m[K,
                 from [01m[K./libavcodec/avcodec.h:44[m[K,
                 from [01m[Klibavformat/avformat.h:312[m[K,
                 from [01m[Klibavformat/dv.c:32[m[K:
[01m[K./libavcodec/packet.h:488:6:[m[K [01;36m[Knote: [m[Kdeclared here
  488 | void [01;36m[Kav_init_packet[m[K(AVPacket *pkt);
      |      [01;36m[K^~~~~~~~~~~~~~[m[K
CC	libavformat/ffmetadec.o
CC	libavformat/ffmetaenc.o
CC	libavformat/fifo.o
CC	libavformat/fifo_test.o
CC	libavformat/file.o
CC	libavformat/filmstripdec.o
CC	libavformat/filmstripenc.o
CC	libavformat/fitsdec.o
CC	libavformat/fitsenc.o
CC	libavformat/flac_picture.o
CC	libavformat/flacdec.o
CC	libavformat/flacenc.o
CC	libavformat/flacenc_header.o
CC	libavformat/flic.o
CC	libavformat/flvdec.o
CC	libavformat/flvenc.o
CC	libavformat/format.o
CC	libavformat/framecrcenc.o
CC	libavformat/framehash.o
CC	libavformat/frmdec.o
CC	libavformat/fsb.o
CC	libavformat/ftp.o
CC	libavformat/fwse.o
CC	libavformat/g722.o
CC	libavformat/g723_1.o
CC	libavformat/g726.o
CC	libavformat/g729dec.o
CC	libavformat/gdv.o
CC	libavformat/genh.o
CC	libavformat/gif.o
CC	libavformat/gifdec.o
CC	libavformat/golomb_tab.o
CC	libavformat/gopher.o
CC	libavformat/gsmdec.o
CC	libavformat/gxf.o
CC	libavformat/gxfenc.o
CC	libavformat/h261dec.o
CC	libavformat/h263dec.o
CC	libavformat/h264dec.o
CC	libavformat/hashenc.o
CC	libavformat/hca.o
CC	libavformat/hcom.o
CC	libavformat/hdsenc.o
CC	libavformat/hevc.o
CC	libavformat/hevcdec.o
CC	libavformat/hls.o
CC	libavformat/hlsenc.o
CC	libavformat/hlsplaylist.o
CC	libavformat/hlsproto.o
CC	libavformat/hnm.o
CC	libavformat/http.o
CC	libavformat/httpauth.o
CC	libavformat/icecast.o
CC	libavformat/icodec.o
CC	libavformat/icoenc.o
CC	libavformat/id3v1.o
CC	libavformat/id3v2.o
CC	libavformat/id3v2enc.o
CC	libavformat/idcin.o
CC	libavformat/idroqdec.o
CC	libavformat/idroqenc.o
CC	libavformat/iff.o
CC	libavformat/ifv.o
CC	libavformat/ilbc.o
CC	libavformat/img2.o
CC	libavformat/img2_alias_pix.o
CC	libavformat/img2_brender_pix.o
CC	libavformat/img2dec.o
CC	libavformat/img2enc.o
CC	libavformat/imx.o
CC	libavformat/ingenientdec.o
CC	libavformat/ip.o
CC	libavformat/ipmovie.o
CC	libavformat/ipudec.o
CC	libavformat/ircam.o
CC	libavformat/ircamdec.o
CC	libavformat/ircamenc.o
CC	libavformat/isom.o
CC	libavformat/isom_tags.o
CC	libavformat/iss.o
CC	libavformat/iv8.o
CC	libavformat/ivfdec.o
CC	libavformat/ivfenc.o
CC	libavformat/jacosubdec.o
CC	libavformat/jacosubenc.o
CC	libavformat/jvdec.o
CC	libavformat/kvag.o
CC	libavformat/latmenc.o
CC	libavformat/libgme.o
CC	libavformat/libmodplug.o
CC	libavformat/librtmp.o
CC	libavformat/libsmbclient.o
CC	libavformat/libsrt.o
CC	libavformat/libssh.o
CC	libavformat/libzmq.o
CC	libavformat/lmlm4.o
In file included from [01m[Klibavformat/libsmbclient.c:21[m[K:
[01m[K/nix/store/4s1nafcc81bcq5j4n7mwkg7aisvyqmjh-samba-4.14.7-dev/include/samba-4.0/libsmbclient.h:1132:38:[m[K [01;35m[Kwarning: [m[K'[01m[Kstruct timeval[m[K' declared inside parameter list will not be visible outside of this definition or declaration
 1132 |                               struct [01;35m[Ktimeval[m[K *tbuf);
      |                                      [01;35m[K^~~~~~~[m[K
[01m[K/nix/store/4s1nafcc81bcq5j4n7mwkg7aisvyqmjh-samba-4.14.7-dev/include/samba-4.0/libsmbclient.h:1970:41:[m[K [01;35m[Kwarning: [m[K'[01m[Kstruct timeval[m[K' declared inside parameter list will not be visible outside of this definition or declaration
 1970 | int smbc_utimes(const char *url, struct [01;35m[Ktimeval[m[K *tbuf);
      |                                         [01;35m[K^~~~~~~[m[K
CC	libavformat/loasdec.o
CC	libavformat/log2_tab.o
CC	libavformat/lrc.o
CC	libavformat/lrcdec.o
CC	libavformat/lrcenc.o
[01m[Klibavformat/libsrt.c:[m[K In function '[01m[Klibsrt_setup[m[K':
[01m[Klibavformat/libsrt.c:417:5:[m[K [01;35m[Kwarning: [m[K'[01m[Ksrt_socket[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  417 |     [01;35m[Kfd[m[K = srt_socket(cur_ai->ai_family, cur_ai->ai_socktype, 0);
      |     [01;35m[K^~[m[K
In file included from [01m[Klibavformat/libsrt.c:24[m[K:
[01m[K/nix/store/z8r488r14rqylx6xk1j70mcy43xdbgcq-srt-1.4.3/include/srt/srt.h:761:41:[m[K [01;36m[Knote: [m[Kdeclared here
  761 | SRT_ATR_DEPRECATED_PX SRT_API SRTSOCKET [01;36m[Ksrt_socket[m[K(int, int, int) SRT_ATR_DEPRECATED;
      |                                         [01;36m[K^~~~~~~~~~[m[K
CC	libavformat/luodatdec.o
CC	libavformat/lvfdec.o
CC	libavformat/lxfdec.o
CC	libavformat/m4vdec.o
CC	libavformat/matroska.o
CC	libavformat/matroskadec.o
CC	libavformat/matroskaenc.o
CC	libavformat/mca.o
CC	libavformat/mccdec.o
CC	libavformat/md5proto.o
CC	libavformat/metadata.o
CC	libavformat/mgsts.o
CC	libavformat/microdvddec.o
CC	libavformat/microdvdenc.o
CC	libavformat/mj2kdec.o
CC	libavformat/mkvtimestamp_v2.o
CC	libavformat/mlpdec.o
CC	libavformat/mlvdec.o
CC	libavformat/mm.o
CC	libavformat/mmf.o
CC	libavformat/mms.o
CC	libavformat/mmsh.o
CC	libavformat/mmst.o
CC	libavformat/mods.o
CC	libavformat/moflex.o
CC	libavformat/mov.o
CC	libavformat/mov_chan.o
CC	libavformat/mov_esds.o
CC	libavformat/movenc.o
CC	libavformat/movenccenc.o
CC	libavformat/movenchint.o
CC	libavformat/mp3dec.o
CC	libavformat/mp3enc.o
CC	libavformat/mpc.o
CC	libavformat/mpc8.o
CC	libavformat/mpeg.o
CC	libavformat/mpegenc.o
CC	libavformat/mpegts.o
CC	libavformat/mpegtsenc.o
CC	libavformat/mpegvideodec.o
CC	libavformat/mpjpeg.o
CC	libavformat/mpjpegdec.o
CC	libavformat/mpl2dec.o
CC	libavformat/mpsubdec.o
CC	libavformat/msf.o
CC	libavformat/msnwc_tcp.o
CC	libavformat/mspdec.o
CC	libavformat/mtaf.o
CC	libavformat/mtv.o
CC	libavformat/musx.o
CC	libavformat/mux.o
CC	libavformat/mvdec.o
CC	libavformat/mvi.o
CC	libavformat/mxf.o
CC	libavformat/mxfdec.o
CC	libavformat/mxfenc.o
CC	libavformat/mxg.o
CC	libavformat/ncdec.o
CC	libavformat/network.o
CC	libavformat/nistspheredec.o
CC	libavformat/nspdec.o
CC	libavformat/nsvdec.o
CC	libavformat/nullenc.o
CC	libavformat/nut.o
CC	libavformat/nutdec.o
CC	libavformat/nutenc.o
CC	libavformat/nuv.o
CC	libavformat/oggdec.o
CC	libavformat/oggenc.o
CC	libavformat/oggparsecelt.o
CC	libavformat/oggparsedirac.o
CC	libavformat/oggparseflac.o
CC	libavformat/oggparseogm.o
CC	libavformat/oggparseopus.o
CC	libavformat/oggparseskeleton.o
CC	libavformat/oggparsespeex.o
CC	libavformat/oggparsetheora.o
CC	libavformat/oggparsevorbis.o
CC	libavformat/oggparsevp8.o
CC	libavformat/oma.o
CC	libavformat/omadec.o
CC	libavformat/omaenc.o
CC	libavformat/options.o
CC	libavformat/os_support.o
CC	libavformat/paf.o
CC	libavformat/pcm.o
CC	libavformat/pcmdec.o
CC	libavformat/pcmenc.o
CC	libavformat/pjsdec.o
CC	libavformat/pmpdec.o
CC	libavformat/pp_bnk.o
CC	libavformat/prompeg.o
CC	libavformat/protocols.o
CC	libavformat/psxstr.o
CC	libavformat/pva.o
CC	libavformat/pvfdec.o
CC	libavformat/qcp.o
[01m[Klibavformat/protocols.c:[m[K In function '[01m[Kavio_enum_protocols[m[K':
[01m[Klibavformat/protocols.c:118:7:[m[K [01;35m[Kwarning: [m[Kassignment discards '[01m[Kconst[m[K' qualifier from pointer target type [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers]8;;[m[K]
  118 |     p [01;35m[K=[m[K p ? p + 1 : url_protocols;
      |       [01;35m[K^[m[K
CC	libavformat/qtpalette.o
CC	libavformat/r3d.o
CC	libavformat/rawdec.o
CC	libavformat/rawenc.o
CC	libavformat/rawutils.o
CC	libavformat/rawvideodec.o
CC	libavformat/rdt.o
CC	libavformat/realtextdec.o
CC	libavformat/redspark.o
CC	libavformat/replaygain.o
CC	libavformat/riff.o
CC	libavformat/riffdec.o
CC	libavformat/riffenc.o
CC	libavformat/rl2.o
CC	libavformat/rm.o
CC	libavformat/rmdec.o
CC	libavformat/rmenc.o
CC	libavformat/rmsipr.o
CC	libavformat/rpl.o
CC	libavformat/rsd.o
CC	libavformat/rso.o
CC	libavformat/rsodec.o
CC	libavformat/rsoenc.o
CC	libavformat/rtp.o
CC	libavformat/rtpdec.o
CC	libavformat/rtpdec_ac3.o
CC	libavformat/rtpdec_amr.o
CC	libavformat/rtpdec_asf.o
CC	libavformat/rtpdec_dv.o
CC	libavformat/rtpdec_g726.o
CC	libavformat/rtpdec_h261.o
CC	libavformat/rtpdec_h263.o
CC	libavformat/rtpdec_h263_rfc2190.o
CC	libavformat/rtpdec_h264.o
CC	libavformat/rtpdec_hevc.o
CC	libavformat/rtpdec_ilbc.o
CC	libavformat/rtpdec_jpeg.o
CC	libavformat/rtpdec_latm.o
CC	libavformat/rtpdec_mpa_robust.o
CC	libavformat/rtpdec_mpeg12.o
CC	libavformat/rtpdec_mpeg4.o
CC	libavformat/rtpdec_mpegts.o
CC	libavformat/rtpdec_qcelp.o
CC	libavformat/rtpdec_qdm2.o
CC	libavformat/rtpdec_qt.o
CC	libavformat/rtpdec_rfc4175.o
CC	libavformat/rtpdec_svq3.o
CC	libavformat/rtpdec_vc2hq.o
CC	libavformat/rtpdec_vp8.o
CC	libavformat/rtpdec_vp9.o
CC	libavformat/rtpdec_xiph.o
CC	libavformat/rtpenc.o
CC	libavformat/rtpenc_aac.o
CC	libavformat/rtpenc_amr.o
CC	libavformat/rtpenc_chain.o
CC	libavformat/rtpenc_h261.o
CC	libavformat/rtpenc_h263.o
CC	libavformat/rtpenc_h263_rfc2190.o
CC	libavformat/rtpenc_h264_hevc.o
CC	libavformat/rtpenc_jpeg.o
CC	libavformat/rtpenc_latm.o
CC	libavformat/rtpenc_mpegts.o
CC	libavformat/rtpenc_mpv.o
CC	libavformat/rtpenc_vc2hq.o
CC	libavformat/rtpenc_vp8.o
CC	libavformat/rtpenc_vp9.o
CC	libavformat/rtpenc_xiph.o
CC	libavformat/rtpproto.o
CC	libavformat/rtsp.o
CC	libavformat/rtspdec.o
CC	libavformat/rtspenc.o
CC	libavformat/s337m.o
CC	libavformat/samidec.o
CC	libavformat/sapdec.o
CC	libavformat/sapenc.o
CC	libavformat/sauce.o
CC	libavformat/sbcdec.o
CC	libavformat/sbgdec.o
CC	libavformat/sccdec.o
CC	libavformat/sccenc.o
CC	libavformat/sdp.o
CC	libavformat/sdr2.o
CC	libavformat/sdsdec.o
CC	libavformat/sdxdec.o
CC	libavformat/segafilm.o
CC	libavformat/segafilmenc.o
CC	libavformat/segment.o
CC	libavformat/serdec.o
CC	libavformat/sga.o
CC	libavformat/shortendec.o
CC	libavformat/sierravmd.o
CC	libavformat/siff.o
CC	libavformat/smacker.o
CC	libavformat/smjpeg.o
CC	libavformat/smjpegdec.o
CC	libavformat/smjpegenc.o
CC	libavformat/smoothstreamingenc.o
CC	libavformat/smush.o
CC	libavformat/sol.o
CC	libavformat/soxdec.o
CC	libavformat/soxenc.o
CC	libavformat/spdif.o
CC	libavformat/spdifdec.o
CC	libavformat/spdifenc.o
CC	libavformat/srtdec.o
CC	libavformat/srtenc.o
CC	libavformat/srtp.o
CC	libavformat/srtpproto.o
CC	libavformat/stldec.o
CC	libavformat/subfile.o
CC	libavformat/subtitles.o
CC	libavformat/subviewer1dec.o
CC	libavformat/subviewerdec.o
CC	libavformat/supdec.o
CC	libavformat/supenc.o
CC	libavformat/svag.o
CC	libavformat/svs.o
CC	libavformat/swf.o
CC	libavformat/swfdec.o
CC	libavformat/swfenc.o
CC	libavformat/takdec.o
CC	libavformat/tcp.o
CC	libavformat/tedcaptionsdec.o
CC	libavformat/tee.o
CC	libavformat/tee_common.o
CC	libavformat/teeproto.o
CC	libavformat/thp.o
CC	libavformat/tiertexseq.o
CC	libavformat/tls.o
CC	libavformat/tls_gnutls.o
CC	libavformat/tmv.o
CC	libavformat/tta.o
CC	libavformat/ttaenc.o
CC	libavformat/ttmlenc.o
CC	libavformat/tty.o
CC	libavformat/txd.o
CC	libavformat/ty.o
CC	libavformat/udp.o
CC	libavformat/uncodedframecrcenc.o
CC	libavformat/unix.o
CC	libavformat/url.o
CC	libavformat/urldecode.o
CC	libavformat/utils.o
CC	libavformat/v210.o
CC	libavformat/vag.o
CC	libavformat/vc1dec.o
CC	libavformat/vc1test.o
CC	libavformat/vc1testenc.o
CC	libavformat/vividas.o
CC	libavformat/vivo.o
CC	libavformat/voc.o
CC	libavformat/voc_packet.o
CC	libavformat/vocdec.o
CC	libavformat/vocenc.o
CC	libavformat/vorbiscomment.o
CC	libavformat/vpcc.o
CC	libavformat/vpk.o
CC	libavformat/vplayerdec.o
CC	libavformat/vqf.o
CC	libavformat/w64.o
CC	libavformat/wavdec.o
CC	libavformat/wavenc.o
CC	libavformat/wc3movie.o
CC	libavformat/webm_chunk.o
CC	libavformat/webmdashenc.o
CC	libavformat/webpenc.o
CC	libavformat/webvttdec.o
CC	libavformat/webvttenc.o
CC	libavformat/westwood_aud.o
CC	libavformat/westwood_vqa.o
CC	libavformat/wsddec.o
CC	libavformat/wtv_common.o
CC	libavformat/wtvdec.o
CC	libavformat/wtvenc.o
CC	libavformat/wv.o
CC	libavformat/wvdec.o
CC	libavformat/wvedec.o
CC	libavformat/wvenc.o
CC	libavformat/xa.o
CC	libavformat/xmv.o
CC	libavformat/xvag.o
CC	libavformat/xwma.o
CC	libavformat/yop.o
CC	libavformat/yuv4mpegdec.o
CC	libavformat/yuv4mpegenc.o
CC	libavcodec/012v.o
CC	libavcodec/4xm.o
CC	libavcodec/8bps.o
CC	libavcodec/8svx.o
CC	libavcodec/a64multienc.o
CC	libavcodec/aac_ac3_parser.o
CC	libavcodec/aac_adtstoasc_bsf.o
CC	libavcodec/aac_parser.o
CC	libavcodec/aaccoder.o
CC	libavcodec/aacdec.o
HOSTCC	libavcodec/sinewin_fixed_tablegen.o
CC	libavcodec/aacenc.o
CC	libavcodec/aacenc_is.o
CC	libavcodec/aacenc_ltp.o
CC	libavcodec/aacenc_pred.o
CC	libavcodec/aacenc_tns.o
CC	libavcodec/aacenctab.o
CC	libavcodec/aacps_common.o
HOSTCC	libavcodec/aacps_fixed_tablegen.o
HOSTCC	libavcodec/aacps_tablegen.o
CC	libavcodec/aacpsdsp_fixed.o
CC	libavcodec/aacpsdsp_float.o
CC	libavcodec/aacpsy.o
CC	libavcodec/aacsbr.o
CC	libavcodec/aacsbr_fixed.o
CC	libavcodec/aactab.o
In file included from [01m[K./libavutil/libm.h:29[m[K,
                 from [01m[Klibavcodec/aacps_tablegen.h:35[m[K,
                 from [01m[Klibavcodec/aacps_tablegen_template.c:39[m[K,
                 from [01m[Klibavcodec/aacps_tablegen.c:24[m[K:
[01m[K./config.h:557:[m[K [01;35m[Kwarning: [m[K"CONFIG_HARDCODED_TABLES" redefined
  557 | #define CONFIG_HARDCODED_TABLES 1
      | 
In file included from [01m[Klibavcodec/aacps_tablegen.c:24[m[K:
[01m[Klibavcodec/aacps_tablegen_template.c:25:[m[K [01;36m[Knote: [m[Kthis is the location of the previous definition
   25 | #define CONFIG_HARDCODED_TABLES 0
      | 
CC	libavcodec/aandcttab.o
CC	libavcodec/aasc.o
CC	libavcodec/ac3.o
CC	libavcodec/ac3_parser.o
CC	libavcodec/ac3dec_data.o
CC	libavcodec/ac3dec_fixed.o
CC	libavcodec/ac3dec_float.o
CC	libavcodec/ac3dsp.o
CC	libavcodec/ac3enc.o
CC	libavcodec/ac3enc_fixed.o
CC	libavcodec/ac3enc_float.o
CC	libavcodec/ac3tab.o
CC	libavcodec/acelp_filters.o
CC	libavcodec/acelp_pitch_delay.o
CC	libavcodec/acelp_vectors.o
CC	libavcodec/adpcm.o
CC	libavcodec/adpcm_data.o
CC	libavcodec/adpcmenc.o
CC	libavcodec/adts_header.o
CC	libavcodec/adts_parser.o
CC	libavcodec/adx.o
CC	libavcodec/adx_parser.o
CC	libavcodec/adxdec.o
CC	libavcodec/adxenc.o
CC	libavcodec/agm.o
CC	libavcodec/aic.o
CC	libavcodec/alac.o
CC	libavcodec/alac_data.o
CC	libavcodec/alacdsp.o
CC	libavcodec/alacenc.o
CC	libavcodec/aliaspixdec.o
CC	libavcodec/aliaspixenc.o
CC	libavcodec/allcodecs.o
CC	libavcodec/alsdec.o
CC	libavcodec/amrnbdec.o
CC	libavcodec/amrwbdec.o
CC	libavcodec/anm.o
CC	libavcodec/ansi.o
CC	libavcodec/apedec.o
CC	libavcodec/aptx.o
CC	libavcodec/aptxdec.o
CC	libavcodec/aptxenc.o
CC	libavcodec/arbc.o
CC	libavcodec/argo.o
CC	libavcodec/ass.o
CC	libavcodec/ass_split.o
CC	libavcodec/assdec.o
CC	libavcodec/assenc.o
CC	libavcodec/asv.o
CC	libavcodec/asvdec.o
CC	libavcodec/asvenc.o
CC	libavcodec/atrac.o
CC	libavcodec/atrac1.o
CC	libavcodec/atrac3.o
CC	libavcodec/atrac3plus.o
CC	libavcodec/atrac3plusdec.o
CC	libavcodec/atrac3plusdsp.o
CC	libavcodec/atrac9dec.o
CC	libavcodec/atsc_a53.o
CC	libavcodec/audio_frame_queue.o
CC	libavcodec/audiodsp.o
CC	libavcodec/aura.o
CC	libavcodec/av1_frame_merge_bsf.o
CC	libavcodec/av1_frame_split_bsf.o
CC	libavcodec/av1_metadata_bsf.o
CC	libavcodec/av1_parse.o
CC	libavcodec/av1_parser.o
CC	libavcodec/av1dec.o
CC	libavcodec/avcodec.o
CC	libavcodec/avdct.o
CC	libavcodec/avfft.o
CC	libavcodec/avpacket.o
CC	libavcodec/avpicture.o
CC	libavcodec/avrndec.o
CC	libavcodec/avs.o
CC	libavcodec/avs2_parser.o
CC	libavcodec/avs3_parser.o
CC	libavcodec/avuidec.o
CC	libavcodec/avuienc.o
CC	libavcodec/bethsoftvideo.o
CC	libavcodec/bfi.o
CC	libavcodec/bgmc.o
CC	libavcodec/bink.o
CC	libavcodec/binkaudio.o
CC	libavcodec/binkdsp.o
CC	libavcodec/bintext.o
CC	libavcodec/bitpacked.o
CC	libavcodec/bitstream.o
CC	libavcodec/bitstream_filter.o
CC	libavcodec/bitstream_filters.o
CC	libavcodec/blockdsp.o
CC	libavcodec/bmp.o
CC	libavcodec/bmp_parser.o
CC	libavcodec/bmpenc.o
CC	libavcodec/bmvaudio.o
CC	libavcodec/bmvvideo.o
CC	libavcodec/brenderpix.o
CC	libavcodec/bsf.o
CC	libavcodec/bswapdsp.o
CC	libavcodec/c93.o
CC	libavcodec/cabac.o
CC	libavcodec/canopus.o
CC	libavcodec/cavs.o
CC	libavcodec/cavs_parser.o
CC	libavcodec/cavsdata.o
CC	libavcodec/cavsdec.o
CC	libavcodec/cavsdsp.o
HOSTCC	libavcodec/cbrt_tablegen.o
HOSTCC	libavcodec/cbrt_fixed_tablegen.o
CC	libavcodec/cbs.o
CC	libavcodec/cbs_av1.o
CC	libavcodec/cbs_bsf.o
CC	libavcodec/cbs_h2645.o
CC	libavcodec/cbs_jpeg.o
CC	libavcodec/cbs_mpeg2.o
CC	libavcodec/cbs_sei.o
CC	libavcodec/cbs_vp9.o
CC	libavcodec/ccaption_dec.o
CC	libavcodec/cdgraphics.o
CC	libavcodec/cdtoons.o
CC	libavcodec/cdxl.o
CC	libavcodec/celp_filters.o
CC	libavcodec/celp_math.o
CC	libavcodec/cfhd.o
CC	libavcodec/cfhddata.o
CC	libavcodec/cfhddsp.o
CC	libavcodec/cfhdenc.o
CC	libavcodec/cfhdencdsp.o
CC	libavcodec/cga_data.o
CC	libavcodec/chomp_bsf.o
CC	libavcodec/cinepak.o
CC	libavcodec/cinepakenc.o
CC	libavcodec/clearvideo.o
CC	libavcodec/cljrdec.o
CC	libavcodec/cljrenc.o
CC	libavcodec/cllc.o
CC	libavcodec/cngdec.o
CC	libavcodec/cngenc.o
CC	libavcodec/codec2utils.o
CC	libavcodec/codec_desc.o
CC	libavcodec/codec_par.o
CC	libavcodec/cook.o
CC	libavcodec/cook_parser.o
HOSTCC	libavcodec/cos_tablegen.o
CC	libavcodec/cpia.o
CC	libavcodec/cri.o
CC	libavcodec/cri_parser.o
CC	libavcodec/cscd.o
CC	libavcodec/cuviddec.o
CC	libavcodec/cyuv.o
CC	libavcodec/d3d11va.o
CC	libavcodec/dca.o
CC	libavcodec/dca_core.o
CC	libavcodec/dca_core_bsf.o
CC	libavcodec/dca_exss.o
CC	libavcodec/dca_lbr.o
CC	libavcodec/dca_parser.o
CC	libavcodec/dca_xll.o
CC	libavcodec/dcaadpcm.o
CC	libavcodec/dcadata.o
CC	libavcodec/dcadct.o
CC	libavcodec/dcadec.o
CC	libavcodec/dcadsp.o
CC	libavcodec/dcaenc.o
CC	libavcodec/dcahuff.o
CC	libavcodec/dct.o
CC	libavcodec/dct32_fixed.o
CC	libavcodec/dct32_float.o
CC	libavcodec/dds.o
CC	libavcodec/decode.o
CC	libavcodec/dfa.o
CC	libavcodec/dirac.o
CC	libavcodec/dirac_arith.o
CC	libavcodec/dirac_dwt.o
CC	libavcodec/dirac_parser.o
CC	libavcodec/dirac_vlc.o
CC	libavcodec/diracdec.o
CC	libavcodec/diracdsp.o
CC	libavcodec/diractab.o
CC	libavcodec/dnxhd_parser.o
CC	libavcodec/dnxhddata.o
CC	libavcodec/dnxhddec.o
CC	libavcodec/dnxhdenc.o
CC	libavcodec/dolby_e.o
CC	libavcodec/dolby_e_parse.o
CC	libavcodec/dolby_e_parser.o
CC	libavcodec/dpcm.o
CC	libavcodec/dpx.o
CC	libavcodec/dpx_parser.o
CC	libavcodec/dpxenc.o
CC	libavcodec/dsd.o
CC	libavcodec/dsddec.o
CC	libavcodec/dsicinaudio.o
CC	libavcodec/dsicinvideo.o
CC	libavcodec/dss_sp.o
CC	libavcodec/dstdec.o
CC	libavcodec/dump_extradata_bsf.o
CC	libavcodec/dv.o
CC	libavcodec/dv_profile.o
CC	libavcodec/dvaudio_parser.o
CC	libavcodec/dvaudiodec.o
CC	libavcodec/dvbsub_parser.o
CC	libavcodec/dvbsubdec.o
CC	libavcodec/dvbsubenc.o
CC	libavcodec/dvd_nav_parser.o
CC	libavcodec/dvdata.o
CC	libavcodec/dvdec.o
CC	libavcodec/dvdsub.o
CC	libavcodec/dvdsub_parser.o
CC	libavcodec/dvdsubdec.o
CC	libavcodec/dvdsubenc.o
HOSTCC	libavcodec/dv_tablegen.o
HOSTCC	libavcodec/dvdata_host.o
CC	libavcodec/dxa.o
CC	libavcodec/dxtory.o
CC	libavcodec/dxv.o
CC	libavcodec/dynamic_hdr10_plus.o
CC	libavcodec/eac3_core_bsf.o
CC	libavcodec/eac3_data.o
CC	libavcodec/eac3enc.o
CC	libavcodec/eacmv.o
CC	libavcodec/eaidct.o
CC	libavcodec/eamad.o
CC	libavcodec/eatgq.o
CC	libavcodec/eatgv.o
CC	libavcodec/eatqi.o
CC	libavcodec/elbg.o
CC	libavcodec/elsdec.o
CC	libavcodec/encode.o
CC	libavcodec/error_resilience.o
CC	libavcodec/escape124.o
CC	libavcodec/escape130.o
CC	libavcodec/evrcdec.o
CC	libavcodec/exif.o
CC	libavcodec/exr.o
CC	libavcodec/exrdsp.o
CC	libavcodec/exrenc.o
CC	libavcodec/extract_extradata_bsf.o
CC	libavcodec/faandct.o
CC	libavcodec/faanidct.o
CC	libavcodec/fastaudio.o
CC	libavcodec/faxcompr.o
CC	libavcodec/fdctdsp.o
CC	libavcodec/fft_fixed_32.o
CC	libavcodec/fft_float.o
CC	libavcodec/fft_init_table.o
CC	libavcodec/ffv1.o
CC	libavcodec/ffv1dec.o
CC	libavcodec/ffv1enc.o
CC	libavcodec/ffwavesynth.o
CC	libavcodec/fic.o
CC	libavcodec/filter_units_bsf.o
CC	libavcodec/fits.o
CC	libavcodec/fitsdec.o
CC	libavcodec/fitsenc.o
CC	libavcodec/flac.o
CC	libavcodec/flac_parser.o
CC	libavcodec/flacdata.o
CC	libavcodec/flacdec.o
CC	libavcodec/flacdsp.o
CC	libavcodec/flacenc.o
CC	libavcodec/flashsv.o
CC	libavcodec/flashsv2enc.o
CC	libavcodec/flashsvenc.o
CC	libavcodec/flicvideo.o
CC	libavcodec/flvdec.o
CC	libavcodec/flvenc.o
CC	libavcodec/fmtconvert.o
CC	libavcodec/fmvc.o
CC	libavcodec/frame_thread_encoder.o
CC	libavcodec/fraps.o
CC	libavcodec/frwu.o
CC	libavcodec/g2meet.o
CC	libavcodec/g722.o
CC	libavcodec/g722dec.o
CC	libavcodec/g722dsp.o
CC	libavcodec/g722enc.o
CC	libavcodec/g723_1.o
CC	libavcodec/g723_1_parser.o
CC	libavcodec/g723_1dec.o
CC	libavcodec/g723_1enc.o
CC	libavcodec/g726.o
CC	libavcodec/g729_parser.o
CC	libavcodec/g729dec.o
CC	libavcodec/g729postfilter.o
CC	libavcodec/gdv.o
CC	libavcodec/gif.o
CC	libavcodec/gif_parser.o
CC	libavcodec/gifdec.o
CC	libavcodec/golomb.o
CC	libavcodec/gsm_parser.o
CC	libavcodec/gsmdec.o
CC	libavcodec/gsmdec_data.o
CC	libavcodec/h261.o
CC	libavcodec/h261_parser.o
CC	libavcodec/h261data.o
CC	libavcodec/h261dec.o
CC	libavcodec/h261enc.o
CC	libavcodec/h263.o
CC	libavcodec/h263_parser.o
CC	libavcodec/h263data.o
CC	libavcodec/h263dec.o
CC	libavcodec/h263dsp.o
CC	libavcodec/h2645_parse.o
CC	libavcodec/h264_cabac.o
CC	libavcodec/h264_cavlc.o
CC	libavcodec/h264_direct.o
CC	libavcodec/h264_levels.o
CC	libavcodec/h264_loopfilter.o
CC	libavcodec/h264_mb.o
CC	libavcodec/h264_metadata_bsf.o
CC	libavcodec/h264_mp4toannexb_bsf.o
CC	libavcodec/h264_parse.o
CC	libavcodec/h264_parser.o
CC	libavcodec/h264_picture.o
CC	libavcodec/h264_ps.o
CC	libavcodec/h264_redundant_pps_bsf.o
CC	libavcodec/h264_refs.o
CC	libavcodec/h264_sei.o
CC	libavcodec/h264_slice.o
CC	libavcodec/h264chroma.o
CC	libavcodec/h264data.o
CC	libavcodec/h264dec.o
CC	libavcodec/h264dsp.o
CC	libavcodec/h264idct.o
CC	libavcodec/h264pred.o
CC	libavcodec/h264qpel.o
CC	libavcodec/h265_metadata_bsf.o
CC	libavcodec/h265_profile_level.o
CC	libavcodec/hap.o
CC	libavcodec/hapdec.o
CC	libavcodec/hapqa_extract_bsf.o
CC	libavcodec/hcadec.o
CC	libavcodec/hcom.o
CC	libavcodec/hevc_cabac.o
CC	libavcodec/hevc_data.o
CC	libavcodec/hevc_filter.o
CC	libavcodec/hevc_mp4toannexb_bsf.o
CC	libavcodec/hevc_mvs.o
CC	libavcodec/hevc_parse.o
CC	libavcodec/hevc_parser.o
CC	libavcodec/hevc_ps.o
CC	libavcodec/hevc_ps_enc.o
CC	libavcodec/hevc_refs.o
CC	libavcodec/hevc_sei.o
CC	libavcodec/hevcdec.o
CC	libavcodec/hevcdsp.o
CC	libavcodec/hevcpred.o
CC	libavcodec/hnm4video.o
CC	libavcodec/hpeldsp.o
CC	libavcodec/hq_hqa.o
CC	libavcodec/hq_hqadata.o
CC	libavcodec/hq_hqadsp.o
CC	libavcodec/hqx.o
CC	libavcodec/hqxdsp.o
CC	libavcodec/hqxvlc.o
CC	libavcodec/htmlsubtitles.o
CC	libavcodec/huffman.o
CC	libavcodec/huffyuv.o
CC	libavcodec/huffyuvdec.o
CC	libavcodec/huffyuvdsp.o
CC	libavcodec/huffyuvenc.o
CC	libavcodec/huffyuvencdsp.o
CC	libavcodec/idcinvideo.o
CC	libavcodec/idctdsp.o
CC	libavcodec/iff.o
CC	libavcodec/iirfilter.o
CC	libavcodec/ilbcdec.o
CC	libavcodec/imc.o
CC	libavcodec/imgconvert.o
CC	libavcodec/imm4.o
CC	libavcodec/imm5.o
CC	libavcodec/imx.o
CC	libavcodec/imx_dump_header_bsf.o
CC	libavcodec/indeo2.o
CC	libavcodec/indeo3.o
CC	libavcodec/indeo4.o
CC	libavcodec/indeo5.o
CC	libavcodec/intelh263dec.o
CC	libavcodec/interplayacm.o
CC	libavcodec/interplayvideo.o
CC	libavcodec/intrax8.o
CC	libavcodec/intrax8dsp.o
CC	libavcodec/ipu_parser.o
CC	libavcodec/ituh263dec.o
CC	libavcodec/ituh263enc.o
CC	libavcodec/ivi.o
CC	libavcodec/ivi_dsp.o
CC	libavcodec/j2kenc.o
CC	libavcodec/jacosubdec.o
CC	libavcodec/jfdctfst.o
CC	libavcodec/jfdctint.o
CC	libavcodec/jni.o
CC	libavcodec/jpeg2000.o
CC	libavcodec/jpeg2000_parser.o
CC	libavcodec/jpeg2000dec.o
CC	libavcodec/jpeg2000dsp.o
CC	libavcodec/jpeg2000dwt.o
CC	libavcodec/jpegls.o
CC	libavcodec/jpeglsdec.o
CC	libavcodec/jpeglsenc.o
CC	libavcodec/jpegtables.o
CC	libavcodec/jrevdct.o
CC	libavcodec/jvdec.o
CC	libavcodec/kbdwin.o
CC	libavcodec/kgv1dec.o
CC	libavcodec/kmvc.o
CC	libavcodec/lagarith.o
CC	libavcodec/lagarithrac.o
CC	libavcodec/latm_parser.o
CC	libavcodec/lcldec.o
CC	libavcodec/lclenc.o
CC	libavcodec/libaomdec.o
CC	libavcodec/libaomenc.o
CC	libavcodec/libcelt_dec.o
CC	libavcodec/libdav1d.o
CC	libavcodec/libgsmdec.o
CC	libavcodec/libgsmenc.o
CC	libavcodec/libmp3lame.o
CC	libavcodec/libopencore-amr.o
CC	libavcodec/libopenjpegdec.o
CC	libavcodec/libopenjpegenc.o
CC	libavcodec/libopus.o
CC	libavcodec/libopusdec.o
CC	libavcodec/libopusenc.o
CC	libavcodec/librsvgdec.o
CC	libavcodec/libspeexdec.o
CC	libavcodec/libspeexenc.o
CC	libavcodec/libsvtav1.o
CC	libavcodec/libtheoraenc.o
CC	libavcodec/libvo-amrwbenc.o
CC	libavcodec/libvorbisdec.o
CC	libavcodec/libvorbisenc.o
CC	libavcodec/libvpx.o
CC	libavcodec/libvpxdec.o
CC	libavcodec/libvpxenc.o
CC	libavcodec/libwebpenc.o
CC	libavcodec/libwebpenc_animencoder.o
CC	libavcodec/libwebpenc_common.o
CC	libavcodec/libx264.o
CC	libavcodec/libx265.o
CC	libavcodec/libxavs.o
CC	libavcodec/libxvid.o
CC	libavcodec/ljpegenc.o
CC	libavcodec/loco.o
CC	libavcodec/log2_tab.o
CC	libavcodec/lossless_audiodsp.o
CC	libavcodec/lossless_videodsp.o
CC	libavcodec/lossless_videoencdsp.o
CC	libavcodec/lpc.o
CC	libavcodec/lscrdec.o
CC	libavcodec/lsp.o
CC	libavcodec/lzf.o
CC	libavcodec/lzw.o
CC	libavcodec/lzwenc.o
CC	libavcodec/m101.o
CC	libavcodec/mace.o
CC	libavcodec/magicyuv.o
CC	libavcodec/magicyuvenc.o
CC	libavcodec/mathtables.o
CC	libavcodec/mdct15.o
CC	libavcodec/mdct_fixed_32.o
CC	libavcodec/mdct_float.o
CC	libavcodec/mdec.o
CC	libavcodec/me_cmp.o
CC	libavcodec/mediacodec.o
CC	libavcodec/metasound.o
CC	libavcodec/metasound_data.o
CC	libavcodec/microdvddec.o
CC	libavcodec/midivid.o
CC	libavcodec/mimic.o
CC	libavcodec/mjpeg2jpeg_bsf.o
CC	libavcodec/mjpeg_parser.o
CC	libavcodec/mjpega_dump_header_bsf.o
CC	libavcodec/mjpegbdec.o
CC	libavcodec/mjpegdec.o
CC	libavcodec/mjpegdec_common.o
CC	libavcodec/mjpegenc.o
CC	libavcodec/mjpegenc_common.o
CC	libavcodec/mjpegenc_huffman.o
CC	libavcodec/mlp.o
CC	libavcodec/mlp_parse.o
CC	libavcodec/mlp_parser.o
CC	libavcodec/mlpdec.o
CC	libavcodec/mlpdsp.o
CC	libavcodec/mlpenc.o
CC	libavcodec/mlz.o
CC	libavcodec/mmvideo.o
CC	libavcodec/mobiclip.o
CC	libavcodec/motion_est.o
HOSTCC	libavcodec/motionpixels_tablegen.o
CC	libavcodec/movsub_bsf.o
CC	libavcodec/movtextdec.o
CC	libavcodec/movtextenc.o
CC	libavcodec/mp3_header_decompress_bsf.o
CC	libavcodec/mpc.o
CC	libavcodec/mpc7.o
CC	libavcodec/mpc8.o
CC	libavcodec/mpeg12.o
CC	libavcodec/mpeg12data.o
CC	libavcodec/mpeg12dec.o
CC	libavcodec/mpeg12enc.o
CC	libavcodec/mpeg12framerate.o
CC	libavcodec/mpeg2_metadata_bsf.o
CC	libavcodec/mpeg4_unpack_bframes_bsf.o
CC	libavcodec/mpeg4audio.o
CC	libavcodec/mpeg4video.o
CC	libavcodec/mpeg4video_parser.o
CC	libavcodec/mpeg4videodec.o
CC	libavcodec/mpeg4videoenc.o
CC	libavcodec/mpeg_er.o
CC	libavcodec/mpegaudio.o
CC	libavcodec/mpegaudio_parser.o
CC	libavcodec/mpegaudiodata.o
HOSTCC	libavcodec/mpegaudiodec_common_tablegen.o
HOSTCC	libavcodec/mpegaudio_tablegen.o
CC	libavcodec/mpegaudiodecheader.o
CC	libavcodec/mpegaudiodsp.o
CC	libavcodec/mpegaudiodsp_data.o
CC	libavcodec/mpegaudiodsp_fixed.o
CC	libavcodec/mpegaudiodsp_float.o
CC	libavcodec/mpegaudioenc_fixed.o
CC	libavcodec/mpegaudioenc_float.o
CC	libavcodec/mpegpicture.o
CC	libavcodec/mpegutils.o
CC	libavcodec/mpegvideo.o
CC	libavcodec/mpegvideo_enc.o
CC	libavcodec/mpegvideo_motion.o
CC	libavcodec/mpegvideo_parser.o
CC	libavcodec/mpegvideodata.o
CC	libavcodec/mpegvideodsp.o
CC	libavcodec/mpegvideoencdsp.o
CC	libavcodec/mpl2dec.o
CC	libavcodec/mqc.o
CC	libavcodec/mqcdec.o
CC	libavcodec/mqcenc.o
CC	libavcodec/mscc.o
CC	libavcodec/msgsmdec.o
CC	libavcodec/msmpeg4.o
CC	libavcodec/msmpeg4data.o
CC	libavcodec/msmpeg4dec.o
CC	libavcodec/msmpeg4enc.o
CC	libavcodec/msp2dec.o
CC	libavcodec/msrle.o
CC	libavcodec/msrledec.o
CC	libavcodec/mss1.o
CC	libavcodec/mss12.o
CC	libavcodec/mss2.o
CC	libavcodec/mss2dsp.o
CC	libavcodec/mss3.o
CC	libavcodec/mss34dsp.o
CC	libavcodec/mss4.o
CC	libavcodec/msvideo1.o
CC	libavcodec/msvideo1enc.o
CC	libavcodec/mv30.o
CC	libavcodec/mvcdec.o
CC	libavcodec/mvha.o
CC	libavcodec/mwsc.o
CC	libavcodec/mxpegdec.o
CC	libavcodec/nellymoser.o
CC	libavcodec/nellymoserdec.o
CC	libavcodec/nellymoserenc.o
CC	libavcodec/noise_bsf.o
CC	libavcodec/notchlc.o
CC	libavcodec/null_bsf.o
CC	libavcodec/nuv.o
CC	libavcodec/nvdec.o
CC	libavcodec/nvdec_h264.o
CC	libavcodec/nvdec_hevc.o
CC	libavcodec/nvdec_mjpeg.o
CC	libavcodec/nvdec_mpeg12.o
CC	libavcodec/nvdec_mpeg4.o
CC	libavcodec/nvdec_vc1.o
CC	libavcodec/nvdec_vp8.o
CC	libavcodec/nvdec_vp9.o
CC	libavcodec/nvenc.o
CC	libavcodec/nvenc_h264.o
CC	libavcodec/nvenc_hevc.o
CC	libavcodec/on2avc.o
CC	libavcodec/on2avcdata.o
CC	libavcodec/options.o
CC	libavcodec/opus.o
CC	libavcodec/opus_celt.o
CC	libavcodec/opus_metadata_bsf.o
CC	libavcodec/opus_parser.o
CC	libavcodec/opus_pvq.o
CC	libavcodec/opus_rc.o
CC	libavcodec/opus_silk.o
CC	libavcodec/opusdec.o
CC	libavcodec/opusdsp.o
CC	libavcodec/opusenc.o
CC	libavcodec/opusenc_psy.o
CC	libavcodec/opustab.o
CC	libavcodec/pafaudio.o
CC	libavcodec/pafvideo.o
CC	libavcodec/pamenc.o
CC	libavcodec/parser.o
CC	libavcodec/parsers.o
CC	libavcodec/pcm-bluray.o
CC	libavcodec/pcm-dvd.o
CC	libavcodec/pcm-dvdenc.o
HOSTCC	libavcodec/pcm_tablegen.o
CC	libavcodec/pcm_rechunk_bsf.o
CC	libavcodec/pcx.o
CC	libavcodec/pcxenc.o
CC	libavcodec/pgssubdec.o
CC	libavcodec/pgxdec.o
CC	libavcodec/photocd.o
CC	libavcodec/pictordec.o
CC	libavcodec/pixblockdsp.o
CC	libavcodec/pixlet.o
CC	libavcodec/png.o
CC	libavcodec/png_parser.o
CC	libavcodec/pngdec.o
CC	libavcodec/pngdsp.o
CC	libavcodec/pngenc.o
CC	libavcodec/pnm.o
CC	libavcodec/pnm_parser.o
CC	libavcodec/pnmdec.o
CC	libavcodec/pnmenc.o
CC	libavcodec/profiles.o
CC	libavcodec/prores_metadata_bsf.o
CC	libavcodec/proresdata.o
CC	libavcodec/proresdec2.o
CC	libavcodec/proresdsp.o
CC	libavcodec/proresenc_anatoliy.o
CC	libavcodec/proresenc_kostya.o
CC	libavcodec/prosumer.o
CC	libavcodec/psd.o
CC	libavcodec/psymodel.o
CC	libavcodec/pthread.o
CC	libavcodec/pthread_frame.o
CC	libavcodec/pthread_slice.o
CC	libavcodec/ptx.o
CC	libavcodec/qcelpdec.o
HOSTCC	libavcodec/qdm2_tablegen.o
CC	libavcodec/qdmc.o
CC	libavcodec/qdrw.o
CC	libavcodec/qpeg.o
CC	libavcodec/qpeldsp.o
In file included from [01m[Klibavcodec/qdm2_tablegen.c:26[m[K:
[01m[Klibavcodec/qdm2_tablegen.h:[m[K In function '[01m[Kbuild_vlc[m[K':
[01m[Klibavcodec/qdm2_tablegen.h:120:30:[m[K [01;35m[Kwarning: [m[Kpointer targets in passing argument 4 of '[01m[Kff_init_vlc_from_lengths[m[K' differ in signedness [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wpointer-sign-Wpointer-sign]8;;[m[K]
  120 |                              [01;35m[K&tab[0][1][m[K, 2, &tab[0][0], 2, 1,
      |                              [01;35m[K^~~~~~~~~~[m[K
      |                              [01;35m[K|[m[K
      |                              [01;35m[Kconst uint8_t * {aka const unsigned char *}[m[K
In file included from [01m[Klibavcodec/tableprint_vlc.h:44[m[K,
                 from [01m[Klibavcodec/qdm2_tablegen.c:24[m[K:
[01m[Klibavcodec/bitstream.c:382:44:[m[K [01;36m[Knote: [m[Kexpected '[01m[Kconst int8_t *[m[K' {aka '[01m[Kconst signed char *[m[K'} but argument is of type '[01m[Kconst uint8_t *[m[K' {aka '[01m[Kconst unsigned char *[m[K'}
  382 |                              [01;36m[Kconst int8_t *lens[m[K, int lens_wrap,
      |                              [01;36m[K~~~~~~~~~~~~~~^~~~[m[K
CC	libavcodec/qsv.o
CC	libavcodec/qsv_api.o
CC	libavcodec/qsvdec.o
CC	libavcodec/qsvenc.o
CC	libavcodec/qsvenc_h264.o
CC	libavcodec/qsvenc_hevc.o
CC	libavcodec/qsvenc_jpeg.o
CC	libavcodec/qsvenc_mpeg2.o
CC	libavcodec/qsvenc_vp9.o
CC	libavcodec/qtrle.o
CC	libavcodec/qtrleenc.o
CC	libavcodec/r210dec.o
CC	libavcodec/r210enc.o
CC	libavcodec/ra144.o
CC	libavcodec/ra144dec.o
CC	libavcodec/ra144enc.o
CC	libavcodec/ra288.o
CC	libavcodec/ralf.o
CC	libavcodec/rangecoder.o
CC	libavcodec/rasc.o
CC	libavcodec/ratecontrol.o
CC	libavcodec/raw.o
CC	libavcodec/rawdec.o
CC	libavcodec/rawenc.o
CC	libavcodec/rdft.o
CC	libavcodec/realtextdec.o
CC	libavcodec/remove_extradata_bsf.o
CC	libavcodec/reverse.o
CC	libavcodec/rl.o
CC	libavcodec/rl2.o
CC	libavcodec/rle.o
CC	libavcodec/roqaudioenc.o
CC	libavcodec/roqvideo.o
CC	libavcodec/roqvideodec.o
CC	libavcodec/roqvideoenc.o
CC	libavcodec/rpza.o
CC	libavcodec/rpzaenc.o
CC	libavcodec/rscc.o
CC	libavcodec/rtjpeg.o
CC	libavcodec/rv10.o
CC	libavcodec/rv10enc.o
CC	libavcodec/rv20enc.o
CC	libavcodec/rv30.o
CC	libavcodec/rv30dsp.o
CC	libavcodec/rv34.o
CC	libavcodec/rv34_parser.o
CC	libavcodec/rv34dsp.o
CC	libavcodec/rv40.o
CC	libavcodec/rv40dsp.o
CC	libavcodec/s302m.o
CC	libavcodec/s302menc.o
CC	libavcodec/samidec.o
CC	libavcodec/sanm.o
CC	libavcodec/sbc.o
CC	libavcodec/sbc_parser.o
CC	libavcodec/sbcdec.o
CC	libavcodec/sbcdec_data.o
CC	libavcodec/sbcdsp.o
CC	libavcodec/sbcdsp_data.o
CC	libavcodec/sbcenc.o
CC	libavcodec/sbrdsp.o
CC	libavcodec/sbrdsp_fixed.o
CC	libavcodec/scpr.o
CC	libavcodec/screenpresso.o
CC	libavcodec/setts_bsf.o
CC	libavcodec/sga.o
CC	libavcodec/sgidec.o
CC	libavcodec/sgienc.o
CC	libavcodec/sgirledec.o
CC	libavcodec/sheervideo.o
CC	libavcodec/shorten.o
CC	libavcodec/simple_idct.o
HOSTCC	libavcodec/sinewin_tablegen.o
CC	libavcodec/sipr.o
CC	libavcodec/sipr16k.o
CC	libavcodec/sipr_parser.o
CC	libavcodec/siren.o
CC	libavcodec/smacker.o
CC	libavcodec/smc.o
CC	libavcodec/snappy.o
CC	libavcodec/snow.o
CC	libavcodec/snow_dwt.o
CC	libavcodec/snowdec.o
CC	libavcodec/snowenc.o
CC	libavcodec/sonic.o
CC	libavcodec/sp5xdec.o
CC	libavcodec/speedhq.o
CC	libavcodec/speedhqenc.o
CC	libavcodec/srtdec.o
CC	libavcodec/srtenc.o
CC	libavcodec/startcode.o
CC	libavcodec/subviewerdec.o
CC	libavcodec/sunrast.o
CC	libavcodec/sunrastenc.o
CC	libavcodec/svq1.o
CC	libavcodec/svq1dec.o
CC	libavcodec/svq1enc.o
CC	libavcodec/svq3.o
CC	libavcodec/synth_filter.o
CC	libavcodec/tak.o
CC	libavcodec/tak_parser.o
CC	libavcodec/takdec.o
CC	libavcodec/takdsp.o
CC	libavcodec/targa.o
CC	libavcodec/targa_y216dec.o
CC	libavcodec/targaenc.o
CC	libavcodec/tdsc.o
CC	libavcodec/textdec.o
CC	libavcodec/texturedsp.o
CC	libavcodec/tiertexseqv.o
CC	libavcodec/tiff.o
CC	libavcodec/tiff_common.o
CC	libavcodec/tiffenc.o
CC	libavcodec/tmv.o
CC	libavcodec/tpeldsp.o
CC	libavcodec/trace_headers_bsf.o
CC	libavcodec/truehd_core_bsf.o
CC	libavcodec/truemotion1.o
CC	libavcodec/truemotion2.o
CC	libavcodec/truemotion2rt.o
CC	libavcodec/truespeech.o
CC	libavcodec/tscc.o
CC	libavcodec/tscc2.o
CC	libavcodec/tta.o
CC	libavcodec/ttadata.o
CC	libavcodec/ttadsp.o
CC	libavcodec/ttaenc.o
CC	libavcodec/ttaencdsp.o
CC	libavcodec/ttmlenc.o
CC	libavcodec/twinvq.o
CC	libavcodec/twinvqdec.o
CC	libavcodec/txd.o
CC	libavcodec/ulti.o
CC	libavcodec/utils.o
CC	libavcodec/utvideodec.o
CC	libavcodec/utvideodsp.o
CC	libavcodec/utvideoenc.o
CC	libavcodec/v210dec.o
CC	libavcodec/v210enc.o
CC	libavcodec/v210x.o
CC	libavcodec/v308dec.o
CC	libavcodec/v308enc.o
CC	libavcodec/v408dec.o
CC	libavcodec/v408enc.o
CC	libavcodec/v410dec.o
CC	libavcodec/v410enc.o
CC	libavcodec/v4l2_buffers.o
CC	libavcodec/v4l2_context.o
CC	libavcodec/v4l2_fmt.o
CC	libavcodec/v4l2_m2m.o
CC	libavcodec/v4l2_m2m_dec.o
CC	libavcodec/v4l2_m2m_enc.o
CC	libavcodec/vaapi_av1.o
CC	libavcodec/vaapi_decode.o
CC	libavcodec/vaapi_encode.o
CC	libavcodec/vaapi_encode_h264.o
CC	libavcodec/vaapi_encode_h265.o
CC	libavcodec/vaapi_encode_mjpeg.o
CC	libavcodec/vaapi_encode_mpeg2.o
CC	libavcodec/vaapi_encode_vp8.o
CC	libavcodec/vaapi_encode_vp9.o
CC	libavcodec/vaapi_h264.o
CC	libavcodec/vaapi_hevc.o
CC	libavcodec/vaapi_mjpeg.o
CC	libavcodec/vaapi_mpeg2.o
CC	libavcodec/vaapi_mpeg4.o
CC	libavcodec/vaapi_vc1.o
CC	libavcodec/vaapi_vp8.o
CC	libavcodec/vaapi_vp9.o
CC	libavcodec/vb.o
CC	libavcodec/vble.o
CC	libavcodec/vc1.o
CC	libavcodec/vc1_block.o
CC	libavcodec/vc1_loopfilter.o
CC	libavcodec/vc1_mc.o
CC	libavcodec/vc1_parser.o
CC	libavcodec/vc1_pred.o
CC	libavcodec/vc1data.o
CC	libavcodec/vc1dec.o
CC	libavcodec/vc1dsp.o
CC	libavcodec/vc2enc.o
CC	libavcodec/vc2enc_dwt.o
CC	libavcodec/vcr1.o
CC	libavcodec/vdpau.o
CC	libavcodec/vdpau_h264.o
CC	libavcodec/vdpau_hevc.o
CC	libavcodec/vdpau_mpeg12.o
CC	libavcodec/vdpau_mpeg4.o
CC	libavcodec/vdpau_vc1.o
CC	libavcodec/vdpau_vp9.o
CC	libavcodec/videodsp.o
CC	libavcodec/vima.o
CC	libavcodec/vmdaudio.o
CC	libavcodec/vmdvideo.o
CC	libavcodec/vmnc.o
CC	libavcodec/vorbis.o
CC	libavcodec/vorbis_data.o
CC	libavcodec/vorbis_parser.o
CC	libavcodec/vorbisdec.o
CC	libavcodec/vorbisdsp.o
CC	libavcodec/vorbisenc.o
CC	libavcodec/vp3.o
CC	libavcodec/vp3_parser.o
CC	libavcodec/vp3dsp.o
CC	libavcodec/vp5.o
CC	libavcodec/vp56.o
CC	libavcodec/vp56data.o
CC	libavcodec/vp56dsp.o
CC	libavcodec/vp56rac.o
CC	libavcodec/vp6.o
CC	libavcodec/vp6dsp.o
CC	libavcodec/vp8.o
CC	libavcodec/vp8_parser.o
CC	libavcodec/vp8dsp.o
CC	libavcodec/vp9.o
CC	libavcodec/vp9_metadata_bsf.o
CC	libavcodec/vp9_parser.o
CC	libavcodec/vp9_raw_reorder_bsf.o
CC	libavcodec/vp9_superframe_bsf.o
CC	libavcodec/vp9_superframe_split_bsf.o
CC	libavcodec/vp9block.o
CC	libavcodec/vp9data.o
CC	libavcodec/vp9dsp.o
CC	libavcodec/vp9dsp_10bpp.o
CC	libavcodec/vp9dsp_12bpp.o
CC	libavcodec/vp9dsp_8bpp.o
CC	libavcodec/vp9lpf.o
CC	libavcodec/vp9mvs.o
CC	libavcodec/vp9prob.o
CC	libavcodec/vp9recon.o
CC	libavcodec/vqavideo.o
CC	libavcodec/wavpack.o
CC	libavcodec/wavpackdata.o
CC	libavcodec/wavpackenc.o
CC	libavcodec/wcmv.o
CC	libavcodec/webp.o
CC	libavcodec/webp_parser.o
CC	libavcodec/webvttdec.o
CC	libavcodec/webvttenc.o
CC	libavcodec/wma.o
CC	libavcodec/wma_common.o
CC	libavcodec/wma_freqs.o
CC	libavcodec/wmadec.o
CC	libavcodec/wmaenc.o
CC	libavcodec/wmalosslessdec.o
CC	libavcodec/wmaprodec.o
CC	libavcodec/wmavoice.o
CC	libavcodec/wmv2.o
CC	libavcodec/wmv2data.o
CC	libavcodec/wmv2dec.o
CC	libavcodec/wmv2dsp.o
CC	libavcodec/wmv2enc.o
CC	libavcodec/wnv1.o
CC	libavcodec/wrapped_avframe.o
CC	libavcodec/ws-snd1.o
X86ASM	libavcodec/x86/aacencdsp.o
STRIP	libavcodec/x86/aacencdsp.o
skipping strip -x libavcodec/x86/aacencdsp.o
CC	libavcodec/x86/aacencdsp_init.o
CC	libavcodec/x86/aacpsdsp_init.o
X86ASM	libavcodec/x86/aacpsdsp.o
X86ASM	libavcodec/x86/ac3dsp.o
CC	libavcodec/x86/ac3dsp_init.o
CC	libavcodec/x86/alacdsp_init.o
STRIP	libavcodec/x86/ac3dsp.o
skipping strip -x libavcodec/x86/ac3dsp.o
STRIP	libavcodec/x86/aacpsdsp.o
skipping strip -x libavcodec/x86/aacpsdsp.o
CC	libavcodec/x86/audiodsp_init.o
X86ASM	libavcodec/x86/alacdsp.o
STRIP	libavcodec/x86/alacdsp.o
skipping strip -x libavcodec/x86/alacdsp.o
CC	libavcodec/x86/blockdsp_init.o
X86ASM	libavcodec/x86/blockdsp.o
X86ASM	libavcodec/x86/audiodsp.o
X86ASM	libavcodec/x86/ac3dsp_downmix.o
STRIP	libavcodec/x86/blockdsp.o
skipping strip -x libavcodec/x86/blockdsp.o
CC	libavcodec/x86/bswapdsp_init.o
CC	libavcodec/x86/cavsdsp.o
STRIP	libavcodec/x86/audiodsp.o
skipping strip -x libavcodec/x86/audiodsp.o
CC	libavcodec/x86/celt_pvq_init.o
X86ASM	libavcodec/x86/bswapdsp.o
STRIP	libavcodec/x86/bswapdsp.o
skipping strip -x libavcodec/x86/bswapdsp.o
STRIP	libavcodec/x86/ac3dsp_downmix.o
skipping strip -x libavcodec/x86/ac3dsp_downmix.o
X86ASM	libavcodec/x86/cavsidct.o
CC	libavcodec/x86/cfhddsp_init.o
X86ASM	libavcodec/x86/cfhdencdsp.o
X86ASM	libavcodec/x86/celt_pvq_search.o
X86ASM	libavcodec/x86/cfhddsp.o
STRIP	libavcodec/x86/cavsidct.o
skipping strip -x libavcodec/x86/cavsidct.o
CC	libavcodec/x86/cfhdencdsp_init.o
CC	libavcodec/x86/constants.o
STRIP	libavcodec/x86/cfhdencdsp.o
skipping strip -x libavcodec/x86/cfhdencdsp.o
STRIP	libavcodec/x86/cfhddsp.o
skipping strip -x libavcodec/x86/cfhddsp.o
CC	libavcodec/x86/dcadsp_init.o
STRIP	libavcodec/x86/celt_pvq_search.o
skipping strip -x libavcodec/x86/celt_pvq_search.o
X86ASM	libavcodec/x86/dcadsp.o
CC	libavcodec/x86/dct_init.o
STRIP	libavcodec/x86/dcadsp.o
skipping strip -x libavcodec/x86/dcadsp.o
CC	libavcodec/x86/dirac_dwt_init.o
X86ASM	libavcodec/x86/dct32.o
X86ASM	libavcodec/x86/dirac_dwt.o
STRIP	libavcodec/x86/dirac_dwt.o
skipping strip -x libavcodec/x86/dirac_dwt.o
CC	libavcodec/x86/diracdsp_init.o
STRIP	libavcodec/x86/dct32.o
skipping strip -x libavcodec/x86/dct32.o
X86ASM	libavcodec/x86/diracdsp.o
X86ASM	libavcodec/x86/dnxhdenc.o
CC	libavcodec/x86/dnxhdenc_init.o
STRIP	libavcodec/x86/dnxhdenc.o
skipping strip -x libavcodec/x86/dnxhdenc.o
CC	libavcodec/x86/exrdsp_init.o
CC	libavcodec/x86/fdct.o
X86ASM	libavcodec/x86/exrdsp.o
STRIP	libavcodec/x86/diracdsp.o
skipping strip -x libavcodec/x86/diracdsp.o
CC	libavcodec/x86/fdctdsp_init.o
CC	libavcodec/x86/fft_init.o
STRIP	libavcodec/x86/exrdsp.o
skipping strip -x libavcodec/x86/exrdsp.o
X86ASM	libavcodec/x86/flac_dsp_gpl.o
STRIP	libavcodec/x86/flac_dsp_gpl.o
skipping strip -x libavcodec/x86/flac_dsp_gpl.o
CC	libavcodec/x86/flacdsp_init.o
X86ASM	libavcodec/x86/fft.o
X86ASM	libavcodec/x86/flacdsp.o
STRIP	libavcodec/x86/fft.o
skipping strip -x libavcodec/x86/fft.o
CC	libavcodec/x86/fmtconvert_init.o
X86ASM	libavcodec/x86/fmtconvert.o
STRIP	libavcodec/x86/flacdsp.o
skipping strip -x libavcodec/x86/flacdsp.o
CC	libavcodec/x86/g722dsp_init.o
X86ASM	libavcodec/x86/g722dsp.o
STRIP	libavcodec/x86/fmtconvert.o
skipping strip -x libavcodec/x86/fmtconvert.o
CC	libavcodec/x86/h263dsp_init.o
X86ASM	libavcodec/x86/fpel.o
STRIP	libavcodec/x86/g722dsp.o
skipping strip -x libavcodec/x86/g722dsp.o
X86ASM	libavcodec/x86/h263_loopfilter.o
STRIP	libavcodec/x86/fpel.o
skipping strip -x libavcodec/x86/fpel.o
STRIP	libavcodec/x86/h263_loopfilter.o
skipping strip -x libavcodec/x86/h263_loopfilter.o
X86ASM	libavcodec/x86/h264_chromamc_10bit.o
STRIP	libavcodec/x86/h264_chromamc_10bit.o
skipping strip -x libavcodec/x86/h264_chromamc_10bit.o
CC	libavcodec/x86/h264_intrapred_init.o
X86ASM	libavcodec/x86/h264_chromamc.o
X86ASM	libavcodec/x86/h264_idct_10bit.o
X86ASM	libavcodec/x86/h264_deblock_10bit.o
CC	libavcodec/x86/h264_qpel.o
X86ASM	libavcodec/x86/h264_intrapred_10bit.o
STRIP	libavcodec/x86/h264_idct_10bit.o
skipping strip -x libavcodec/x86/h264_idct_10bit.o
STRIP	libavcodec/x86/h264_chromamc.o
skipping strip -x libavcodec/x86/h264_chromamc.o
libavcodec/x86/h264_idct.asm:1152: warning: redefining multi-line macro `STORE_DIFFx2'
X86ASM	libavcodec/x86/h264_idct.o
X86ASM	libavcodec/x86/h264_deblock.o
STRIP	libavcodec/x86/h264_deblock_10bit.o
skipping strip -x libavcodec/x86/h264_deblock_10bit.o
X86ASM	libavcodec/x86/h264_intrapred.o
X86ASM	libavcodec/x86/h264_weight.o
STRIP	libavcodec/x86/h264_intrapred_10bit.o
skipping strip -x libavcodec/x86/h264_intrapred_10bit.o
STRIP	libavcodec/x86/h264_weight.o
skipping strip -x libavcodec/x86/h264_weight.o
CC	libavcodec/x86/h264chroma_init.o
X86ASM	libavcodec/x86/h264_qpel_10bit.o
X86ASM	libavcodec/x86/h264_weight_10bit.o
X86ASM	libavcodec/x86/h264_qpel_8bit.o
CC	libavcodec/x86/h264dsp_init.o
STRIP	libavcodec/x86/h264_weight_10bit.o
skipping strip -x libavcodec/x86/h264_weight_10bit.o
libavcodec/x86/h264_idct.asm:1152: warning: redefining multi-line macro `STORE_DIFFx2'
STRIP	libavcodec/x86/h264_idct.o
skipping strip -x libavcodec/x86/h264_idct.o
X86ASM	libavcodec/x86/hevc_add_res.o
STRIP	libavcodec/x86/h264_deblock.o
skipping strip -x libavcodec/x86/h264_deblock.o
STRIP	libavcodec/x86/hevc_add_res.o
skipping strip -x libavcodec/x86/hevc_add_res.o
STRIP	libavcodec/x86/h264_intrapred.o
skipping strip -x libavcodec/x86/h264_intrapred.o
CC	libavcodec/x86/hevcdsp_init.o
STRIP	libavcodec/x86/h264_qpel_10bit.o
skipping strip -x libavcodec/x86/h264_qpel_10bit.o
STRIP	libavcodec/x86/h264_qpel_8bit.o
skipping strip -x libavcodec/x86/h264_qpel_8bit.o
CC	libavcodec/x86/hpeldsp_init.o
X86ASM	libavcodec/x86/hpeldsp.o
X86ASM	libavcodec/x86/hevc_sao.o
STRIP	libavcodec/x86/hpeldsp.o
skipping strip -x libavcodec/x86/hpeldsp.o
CC	libavcodec/x86/hpeldsp_vp3_init.o
X86ASM	libavcodec/x86/hpeldsp_vp3.o
STRIP	libavcodec/x86/hpeldsp_vp3.o
skipping strip -x libavcodec/x86/hpeldsp_vp3.o
STRIP	libavcodec/x86/hevc_sao.o
skipping strip -x libavcodec/x86/hevc_sao.o
CC	libavcodec/x86/huffyuvdsp_init.o
X86ASM	libavcodec/x86/huffyuvdsp.o
STRIP	libavcodec/x86/huffyuvdsp.o
skipping strip -x libavcodec/x86/huffyuvdsp.o
X86ASM	libavcodec/x86/hevc_deblock.o
X86ASM	libavcodec/x86/huffyuvencdsp.o
CC	libavcodec/x86/huffyuvencdsp_init.o
STRIP	libavcodec/x86/huffyuvencdsp.o
skipping strip -x libavcodec/x86/huffyuvencdsp.o
X86ASM	libavcodec/x86/hevc_idct.o
CC	libavcodec/x86/idctdsp_init.o
X86ASM	libavcodec/x86/idctdsp.o
X86ASM	libavcodec/x86/hevc_sao_10bit.o
STRIP	libavcodec/x86/idctdsp.o
skipping strip -x libavcodec/x86/idctdsp.o
X86ASM	libavcodec/x86/jpeg2000dsp.o
CC	libavcodec/x86/jpeg2000dsp_init.o
STRIP	libavcodec/x86/jpeg2000dsp.o
skipping strip -x libavcodec/x86/jpeg2000dsp.o
X86ASM	libavcodec/x86/imdct36.o
CC	libavcodec/x86/lossless_audiodsp_init.o
X86ASM	libavcodec/x86/lossless_audiodsp.o
STRIP	libavcodec/x86/lossless_audiodsp.o
skipping strip -x libavcodec/x86/lossless_audiodsp.o
CC	libavcodec/x86/lossless_videodsp_init.o
X86ASM	libavcodec/x86/lossless_videodsp.o
X86ASM	libavcodec/x86/lossless_videoencdsp.o
STRIP	libavcodec/x86/lossless_videoencdsp.o
skipping strip -x libavcodec/x86/lossless_videoencdsp.o
CC	libavcodec/x86/lossless_videoencdsp_init.o
STRIP	libavcodec/x86/imdct36.o
skipping strip -x libavcodec/x86/imdct36.o
CC	libavcodec/x86/lpc.o
STRIP	libavcodec/x86/lossless_videodsp.o
skipping strip -x libavcodec/x86/lossless_videodsp.o
X86ASM	libavcodec/x86/mdct15.o
CC	libavcodec/x86/mdct15_init.o
STRIP	libavcodec/x86/mdct15.o
skipping strip -x libavcodec/x86/mdct15.o
STRIP	libavcodec/x86/hevc_deblock.o
skipping strip -x libavcodec/x86/hevc_deblock.o
CC	libavcodec/x86/me_cmp_init.o
STRIP	libavcodec/x86/hevc_sao_10bit.o
skipping strip -x libavcodec/x86/hevc_sao_10bit.o
CC	libavcodec/x86/mlpdsp_init.o
X86ASM	libavcodec/x86/mlpdsp.o
STRIP	libavcodec/x86/hevc_idct.o
skipping strip -x libavcodec/x86/hevc_idct.o
CC	libavcodec/x86/mpegaudiodsp.o
CC	libavcodec/x86/mpegvideo.o
STRIP	libavcodec/x86/mlpdsp.o
skipping strip -x libavcodec/x86/mlpdsp.o
CC	libavcodec/x86/mpegvideodsp.o
X86ASM	libavcodec/x86/me_cmp.o
CC	libavcodec/x86/mpegvideoenc.o
CC	libavcodec/x86/mpegvideoencdsp_init.o
X86ASM	libavcodec/x86/mpegvideoencdsp.o
STRIP	libavcodec/x86/mpegvideoencdsp.o
skipping strip -x libavcodec/x86/mpegvideoencdsp.o
CC	libavcodec/x86/opusdsp_init.o
X86ASM	libavcodec/x86/opusdsp.o
STRIP	libavcodec/x86/opusdsp.o
skipping strip -x libavcodec/x86/opusdsp.o
CC	libavcodec/x86/pixblockdsp_init.o
X86ASM	libavcodec/x86/pixblockdsp.o
STRIP	libavcodec/x86/pixblockdsp.o
skipping strip -x libavcodec/x86/pixblockdsp.o
X86ASM	libavcodec/x86/pngdsp.o
CC	libavcodec/x86/pngdsp_init.o
STRIP	libavcodec/x86/pngdsp.o
skipping strip -x libavcodec/x86/pngdsp.o
STRIP	libavcodec/x86/me_cmp.o
skipping strip -x libavcodec/x86/me_cmp.o
CC	libavcodec/x86/proresdsp_init.o
X86ASM	libavcodec/x86/qpel.o
CC	libavcodec/x86/qpeldsp_init.o
X86ASM	libavcodec/x86/proresdsp.o
STRIP	libavcodec/x86/qpel.o
skipping strip -x libavcodec/x86/qpel.o
CC	libavcodec/x86/rv34dsp_init.o
X86ASM	libavcodec/x86/rv34dsp.o
STRIP	libavcodec/x86/rv34dsp.o
skipping strip -x libavcodec/x86/rv34dsp.o
STRIP	libavcodec/x86/proresdsp.o
skipping strip -x libavcodec/x86/proresdsp.o
CC	libavcodec/x86/rv40dsp_init.o
CC	libavcodec/x86/sbcdsp_init.o
CC	libavcodec/x86/sbrdsp_init.o
X86ASM	libavcodec/x86/sbcdsp.o
X86ASM	libavcodec/x86/qpeldsp.o
STRIP	libavcodec/x86/sbcdsp.o
skipping strip -x libavcodec/x86/sbcdsp.o
X86ASM	libavcodec/x86/rv40dsp.o
X86ASM	libavcodec/x86/sbrdsp.o
STRIP	libavcodec/x86/sbrdsp.o
skipping strip -x libavcodec/x86/sbrdsp.o
STRIP	libavcodec/x86/rv40dsp.o
skipping strip -x libavcodec/x86/rv40dsp.o
CC	libavcodec/x86/snowdsp.o
CC	libavcodec/x86/svq1enc_init.o
X86ASM	libavcodec/x86/svq1enc.o
STRIP	libavcodec/x86/svq1enc.o
skipping strip -x libavcodec/x86/svq1enc.o
CC	libavcodec/x86/synth_filter_init.o
STRIP	libavcodec/x86/qpeldsp.o
skipping strip -x libavcodec/x86/qpeldsp.o
X86ASM	libavcodec/x86/synth_filter.o
X86ASM	libavcodec/x86/takdsp.o
STRIP	libavcodec/x86/takdsp.o
skipping strip -x libavcodec/x86/takdsp.o
CC	libavcodec/x86/takdsp_init.o
STRIP	libavcodec/x86/synth_filter.o
skipping strip -x libavcodec/x86/synth_filter.o
X86ASM	libavcodec/x86/ttadsp.o
CC	libavcodec/x86/ttadsp_init.o
STRIP	libavcodec/x86/ttadsp.o
skipping strip -x libavcodec/x86/ttadsp.o
CC	libavcodec/x86/ttaencdsp_init.o
X86ASM	libavcodec/x86/ttaencdsp.o
CC	libavcodec/x86/utvideodsp_init.o
X86ASM	libavcodec/x86/utvideodsp.o
CC	libavcodec/x86/v210-init.o
STRIP	libavcodec/x86/ttaencdsp.o
skipping strip -x libavcodec/x86/ttaencdsp.o
X86ASM	libavcodec/x86/hevc_mc.o
STRIP	libavcodec/x86/utvideodsp.o
skipping strip -x libavcodec/x86/utvideodsp.o
CC	libavcodec/x86/v210enc_init.o
X86ASM	libavcodec/x86/v210.o
X86ASM	libavcodec/x86/v210enc.o
CC	libavcodec/x86/vc1dsp_init.o
STRIP	libavcodec/x86/v210.o
skipping strip -x libavcodec/x86/v210.o
STRIP	libavcodec/x86/v210enc.o
skipping strip -x libavcodec/x86/v210enc.o
X86ASM	libavcodec/x86/simple_idct10.o
X86ASM	libavcodec/x86/vc1dsp_mc.o
CC	libavcodec/x86/vc1dsp_mmx.o
X86ASM	libavcodec/x86/vc1dsp_loopfilter.o
STRIP	libavcodec/x86/vc1dsp_mc.o
skipping strip -x libavcodec/x86/vc1dsp_mc.o
CC	libavcodec/x86/videodsp_init.o
X86ASM	libavcodec/x86/vorbisdsp.o
X86ASM	libavcodec/x86/videodsp.o
STRIP	libavcodec/x86/vc1dsp_loopfilter.o
skipping strip -x libavcodec/x86/vc1dsp_loopfilter.o
CC	libavcodec/x86/vorbisdsp_init.o
STRIP	libavcodec/x86/vorbisdsp.o
skipping strip -x libavcodec/x86/vorbisdsp.o
CC	libavcodec/x86/vp3dsp_init.o
STRIP	libavcodec/x86/videodsp.o
skipping strip -x libavcodec/x86/videodsp.o
X86ASM	libavcodec/x86/vp3dsp.o
CC	libavcodec/x86/vp6dsp_init.o
X86ASM	libavcodec/x86/vp6dsp.o
STRIP	libavcodec/x86/vp6dsp.o
skipping strip -x libavcodec/x86/vp6dsp.o
CC	libavcodec/x86/vp8dsp_init.o
STRIP	libavcodec/x86/vp3dsp.o
skipping strip -x libavcodec/x86/vp3dsp.o
CC	libavcodec/x86/vp9dsp_init.o
X86ASM	libavcodec/x86/vp8dsp.o
CC	libavcodec/x86/vp9dsp_init_10bpp.o
X86ASM	libavcodec/x86/simple_idct.o
STRIP	libavcodec/x86/simple_idct10.o
skipping strip -x libavcodec/x86/simple_idct10.o
CC	libavcodec/x86/vp9dsp_init_12bpp.o
CC	libavcodec/x86/vp9dsp_init_16bpp.o
STRIP	libavcodec/x86/vp8dsp.o
skipping strip -x libavcodec/x86/vp8dsp.o
X86ASM	libavcodec/x86/vp8dsp_loopfilter.o
X86ASM	libavcodec/x86/vp9intrapred.o
X86ASM	libavcodec/x86/vp9intrapred_16bpp.o
STRIP	libavcodec/x86/vp8dsp_loopfilter.o
skipping strip -x libavcodec/x86/vp8dsp_loopfilter.o
STRIP	libavcodec/x86/vp9intrapred.o
skipping strip -x libavcodec/x86/vp9intrapred.o
STRIP	libavcodec/x86/simple_idct.o
skipping strip -x libavcodec/x86/simple_idct.o
X86ASM	libavcodec/x86/vp9mc_16bpp.o
X86ASM	libavcodec/x86/vp9mc.o
STRIP	libavcodec/x86/vp9mc_16bpp.o
skipping strip -x libavcodec/x86/vp9mc_16bpp.o
STRIP	libavcodec/x86/vp9intrapred_16bpp.o
skipping strip -x libavcodec/x86/vp9intrapred_16bpp.o
CC	libavcodec/x86/xvididct_init.o
X86ASM	libavcodec/x86/xvididct.o
X86ASM	libavcodec/x86/vp9itxfm_16bpp.o
STRIP	libavcodec/x86/vp9mc.o
skipping strip -x libavcodec/x86/vp9mc.o
CC	libavcodec/xan.o
STRIP	libavcodec/x86/xvididct.o
skipping strip -x libavcodec/x86/xvididct.o
CC	libavcodec/xbm_parser.o
CC	libavcodec/xbmdec.o
CC	libavcodec/xbmenc.o
CC	libavcodec/xface.o
CC	libavcodec/xfacedec.o
STRIP	libavcodec/x86/hevc_mc.o
skipping strip -x libavcodec/x86/hevc_mc.o
CC	libavcodec/xfaceenc.o
CC	libavcodec/xiph.o
CC	libavcodec/xl.o
CC	libavcodec/xma_parser.o
X86ASM	libavcodec/x86/vp9lpf_16bpp.o
CC	libavcodec/xpmdec.o
CC	libavcodec/xsubdec.o
CC	libavcodec/xsubenc.o
X86ASM	libavcodec/x86/vp9lpf.o
CC	libavcodec/xvididct.o
CC	libavcodec/xwddec.o
CC	libavcodec/xwdenc.o
CC	libavcodec/xxan.o
CC	libavcodec/y41pdec.o
CC	libavcodec/y41penc.o
CC	libavcodec/ylc.o
STRIP	libavcodec/x86/vp9itxfm_16bpp.o
skipping strip -x libavcodec/x86/vp9itxfm_16bpp.o
CC	libavcodec/yop.o
CC	libavcodec/yuv4dec.o
CC	libavcodec/yuv4enc.o
CC	libavcodec/zerocodec.o
CC	libavcodec/zmbv.o
CC	libavcodec/zmbvenc.o
CC	libswresample/audioconvert.o
CC	libswresample/dither.o
CC	libswresample/log2_tab.o
CC	libswresample/options.o
CC	libswresample/rematrix.o
CC	libswresample/resample.o
CC	libswresample/resample_dsp.o
CC	libswresample/soxr_resample.o
CC	libswresample/swresample.o
STRIP	libavcodec/x86/vp9lpf_16bpp.o
skipping strip -x libavcodec/x86/vp9lpf_16bpp.o
CC	libswresample/swresample_frame.o
CC	libswresample/x86/audio_convert_init.o
CC	libswresample/x86/rematrix_init.o
X86ASM	libswresample/x86/rematrix.o
STRIP	libswresample/x86/rematrix.o
skipping strip -x libswresample/x86/rematrix.o
CC	libswresample/x86/resample_init.o
CC	libavresample/audio_convert.o
CC	libavresample/audio_data.o
CC	libavresample/audio_mix.o
X86ASM	libswresample/x86/resample.o
CC	libavresample/audio_mix_matrix.o
In file included from [01m[Klibavresample/audio_convert.h:26[m[K,
                 from [01m[Klibavresample/audio_convert.c:30[m[K:
[01m[Klibavresample/internal.h:63:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   63 |     enum [01;35m[KAVMixCoeffType[m[K mix_coeff_type;         /**< mixing coefficient type */
      |          [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_convert.h:25[m[K,
                 from [01m[Klibavresample/audio_convert.c:30[m[K:
[01m[Klibavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_convert.h:26[m[K,
                 from [01m[Klibavresample/audio_convert.c:30[m[K:
[01m[Klibavresample/internal.h:73:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleFilterType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |     enum [01;35m[KAVResampleFilterType[m[K filter_type;      /**< resampling filter type */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_convert.h:25[m[K,
                 from [01m[Klibavresample/audio_convert.c:30[m[K:
[01m[Klibavresample/avresample.h:123:27:[m[K [01;36m[Knote: [m[Kdeclared here
  123 | enum attribute_deprecated [01;36m[KAVResampleFilterType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_convert.h:26[m[K,
                 from [01m[Klibavresample/audio_convert.c:30[m[K:
[01m[Klibavresample/internal.h:75:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleDitherMethod[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   75 |     enum [01;35m[KAVResampleDitherMethod[m[K dither_method;  /**< dither method          */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_convert.h:25[m[K,
                 from [01m[Klibavresample/audio_convert.c:30[m[K:
[01m[Klibavresample/avresample.h:132:27:[m[K [01;36m[Knote: [m[Kdeclared here
  132 | enum attribute_deprecated [01;36m[KAVResampleDitherMethod[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_convert.c:32[m[K:
[01m[Klibavresample/dither.h:91:30:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleDitherMethod[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   91 |                         enum [01;35m[KAVResampleDitherMethod[m[K method);
      |                              [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_convert.h:25[m[K,
                 from [01m[Klibavresample/audio_convert.c:30[m[K:
[01m[Klibavresample/avresample.h:132:27:[m[K [01;36m[Knote: [m[Kdeclared here
  132 | enum attribute_deprecated [01;36m[KAVResampleDitherMethod[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
STRIP	libswresample/x86/resample.o
skipping strip -x libswresample/x86/resample.o
CC	libavresample/dither.o
X86ASM	libswresample/x86/audio_convert.o
In file included from [01m[Klibavresample/audio_data.h:30[m[K,
                 from [01m[Klibavresample/audio_data.c:25[m[K:
[01m[Klibavresample/internal.h:63:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   63 |     enum [01;35m[KAVMixCoeffType[m[K mix_coeff_type;         /**< mixing coefficient type */
      |          [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_data.h:29[m[K,
                 from [01m[Klibavresample/audio_data.c:25[m[K:
[01m[Klibavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_data.h:30[m[K,
                 from [01m[Klibavresample/audio_data.c:25[m[K:
[01m[Klibavresample/internal.h:73:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleFilterType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |     enum [01;35m[KAVResampleFilterType[m[K filter_type;      /**< resampling filter type */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_data.h:29[m[K,
                 from [01m[Klibavresample/audio_data.c:25[m[K:
[01m[Klibavresample/avresample.h:123:27:[m[K [01;36m[Knote: [m[Kdeclared here
  123 | enum attribute_deprecated [01;36m[KAVResampleFilterType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_data.h:30[m[K,
                 from [01m[Klibavresample/audio_data.c:25[m[K:
[01m[Klibavresample/internal.h:75:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleDitherMethod[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   75 |     enum [01;35m[KAVResampleDitherMethod[m[K dither_method;  /**< dither method          */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_data.h:29[m[K,
                 from [01m[Klibavresample/audio_data.c:25[m[K:
[01m[Klibavresample/avresample.h:132:27:[m[K [01;36m[Knote: [m[Kdeclared here
  132 | enum attribute_deprecated [01;36m[KAVResampleDitherMethod[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_mix.c:27[m[K:
[01m[Klibavresample/internal.h:63:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   63 |     enum [01;35m[KAVMixCoeffType[m[K mix_coeff_type;         /**< mixing coefficient type */
      |          [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_mix.c:26[m[K:
[01m[Klibavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_mix.c:27[m[K:
[01m[Klibavresample/internal.h:73:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleFilterType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |     enum [01;35m[KAVResampleFilterType[m[K filter_type;      /**< resampling filter type */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_mix.c:26[m[K:
[01m[Klibavresample/avresample.h:123:27:[m[K [01;36m[Knote: [m[Kdeclared here
  123 | enum attribute_deprecated [01;36m[KAVResampleFilterType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_mix.c:27[m[K:
[01m[Klibavresample/internal.h:75:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleDitherMethod[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   75 |     enum [01;35m[KAVResampleDitherMethod[m[K dither_method;  /**< dither method          */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
CC	libavresample/options.o
In file included from [01m[Klibavresample/audio_mix.c:26[m[K:
[01m[Klibavresample/avresample.h:132:27:[m[K [01;36m[Knote: [m[Kdeclared here
  132 | enum attribute_deprecated [01;36m[KAVResampleDitherMethod[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_mix.c:29[m[K:
[01m[Klibavresample/audio_mix.h:55:33:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   55 |                            enum [01;35m[KAVMixCoeffType[m[K coeff_type, int in_channels,
      |                                 [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_mix.c:26[m[K:
[01m[Klibavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
[01m[Klibavresample/audio_mix.c:36:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   36 |     enum [01;35m[KAVMixCoeffType[m[K coeff_type;
      |          [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_mix.c:26[m[K:
[01m[Klibavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
[01m[Klibavresample/audio_mix.c:62:33:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   62 |                            enum [01;35m[KAVMixCoeffType[m[K coeff_type, int in_channels,
      |                                 [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_mix.c:26[m[K:
[01m[Klibavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
[01m[Klibavresample/audio_mix.c:[m[K In function '[01m[Kff_audio_mix_alloc[m[K':
[01m[Klibavresample/audio_mix.c:378:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_build_matrix[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  378 |         [01;35m[Kret[m[K = avresample_build_matrix(avr->in_channel_layout,
      |         [01;35m[K^~~[m[K
In file included from [01m[Klibavresample/audio_mix.c:26[m[K:
[01m[Klibavresample/avresample.h:286:5:[m[K [01;36m[Knote: [m[Kdeclared here
  286 | int [01;36m[Kavresample_build_matrix[m[K(uint64_t in_layout, uint64_t out_layout,
      |     [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~[m[K
CC	libavresample/resample.o
CC	libavresample/utils.o
In file included from [01m[Klibavresample/audio_mix_matrix.c:28[m[K:
[01m[Klibavresample/internal.h:63:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   63 |     enum [01;35m[KAVMixCoeffType[m[K mix_coeff_type;         /**< mixing coefficient type */
      |          [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_mix_matrix.c:27[m[K:
[01m[Klibavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_mix_matrix.c:28[m[K:
[01m[Klibavresample/internal.h:73:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleFilterType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |     enum [01;35m[KAVResampleFilterType[m[K filter_type;      /**< resampling filter type */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_mix_matrix.c:27[m[K:
[01m[Klibavresample/avresample.h:123:27:[m[K [01;36m[Knote: [m[Kdeclared here
  123 | enum attribute_deprecated [01;36m[KAVResampleFilterType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_mix_matrix.c:28[m[K:
[01m[Klibavresample/internal.h:75:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleDitherMethod[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   75 |     enum [01;35m[KAVResampleDitherMethod[m[K dither_method;  /**< dither method          */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_mix_matrix.c:27[m[K:
[01m[Klibavresample/avresample.h:132:27:[m[K [01;36m[Knote: [m[Kdeclared here
  132 | enum attribute_deprecated [01;36m[KAVResampleDitherMethod[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_mix_matrix.c:30[m[K:
[01m[Klibavresample/audio_mix.h:55:33:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   55 |                            enum [01;35m[KAVMixCoeffType[m[K coeff_type, int in_channels,
      |                                 [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_mix_matrix.c:27[m[K:
[01m[Klibavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_convert.h:26[m[K,
                 from [01m[Klibavresample/dither.c:39[m[K:
[01m[Klibavresample/internal.h:63:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   63 |     enum [01;35m[KAVMixCoeffType[m[K mix_coeff_type;         /**< mixing coefficient type */
      |          [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_convert.h:25[m[K,
                 from [01m[Klibavresample/dither.c:39[m[K:
[01m[Klibavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_convert.h:26[m[K,
                 from [01m[Klibavresample/dither.c:39[m[K:
[01m[Klibavresample/internal.h:73:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleFilterType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |     enum [01;35m[KAVResampleFilterType[m[K filter_type;      /**< resampling filter type */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_convert.h:25[m[K,
                 from [01m[Klibavresample/dither.c:39[m[K:
[01m[Klibavresample/avresample.h:123:27:[m[K [01;36m[Knote: [m[Kdeclared here
  123 | enum attribute_deprecated [01;36m[KAVResampleFilterType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_convert.h:26[m[K,
                 from [01m[Klibavresample/dither.c:39[m[K:
[01m[Klibavresample/internal.h:75:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleDitherMethod[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   75 |     enum [01;35m[KAVResampleDitherMethod[m[K dither_method;  /**< dither method          */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_convert.h:25[m[K,
                 from [01m[Klibavresample/dither.c:39[m[K:
[01m[Klibavresample/avresample.h:132:27:[m[K [01;36m[Knote: [m[Kdeclared here
  132 | enum attribute_deprecated [01;36m[KAVResampleDitherMethod[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/dither.c:40[m[K:
[01m[Klibavresample/dither.h:91:30:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleDitherMethod[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   91 |                         enum [01;35m[KAVResampleDitherMethod[m[K method);
      |                              [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_convert.h:25[m[K,
                 from [01m[Klibavresample/dither.c:39[m[K:
[01m[Klibavresample/avresample.h:132:27:[m[K [01;36m[Knote: [m[Kdeclared here
  132 | enum attribute_deprecated [01;36m[KAVResampleDitherMethod[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/dither.c:56:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleDitherMethod[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   56 |     enum [01;35m[KAVResampleDitherMethod[m[K method;
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_convert.h:25[m[K,
                 from [01m[Klibavresample/dither.c:39[m[K:
[01m[Klibavresample/avresample.h:132:27:[m[K [01;36m[Knote: [m[Kdeclared here
  132 | enum attribute_deprecated [01;36m[KAVResampleDitherMethod[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/dither.c:330:38:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleDitherMethod[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  330 |                                 enum [01;35m[KAVResampleDitherMethod[m[K method)
      |                                      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/audio_convert.h:25[m[K,
                 from [01m[Klibavresample/dither.c:39[m[K:
[01m[Klibavresample/avresample.h:132:27:[m[K [01;36m[Knote: [m[Kdeclared here
  132 | enum attribute_deprecated [01;36m[KAVResampleDitherMethod[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
CC	libavresample/x86/audio_convert_init.o
STRIP	libavcodec/x86/vp9lpf.o
skipping strip -x libavcodec/x86/vp9lpf.o
In file included from [01m[Klibavresample/options.c:27[m[K:
[01m[Klibavresample/internal.h:63:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   63 |     enum [01;35m[KAVMixCoeffType[m[K mix_coeff_type;         /**< mixing coefficient type */
      |          [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/options.c:26[m[K:
[01m[Klibavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/options.c:27[m[K:
[01m[Klibavresample/internal.h:73:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleFilterType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |     enum [01;35m[KAVResampleFilterType[m[K filter_type;      /**< resampling filter type */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/options.c:26[m[K:
[01m[Klibavresample/avresample.h:123:27:[m[K [01;36m[Knote: [m[Kdeclared here
  123 | enum attribute_deprecated [01;36m[KAVResampleFilterType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/options.c:27[m[K:
[01m[Klibavresample/internal.h:75:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleDitherMethod[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   75 |     enum [01;35m[KAVResampleDitherMethod[m[K dither_method;  /**< dither method          */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/options.c:26[m[K:
[01m[Klibavresample/avresample.h:132:27:[m[K [01;36m[Knote: [m[Kdeclared here
  132 | enum attribute_deprecated [01;36m[KAVResampleDitherMethod[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/options.c:28[m[K:
[01m[Klibavresample/audio_mix.h:55:33:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   55 |                            enum [01;35m[KAVMixCoeffType[m[K coeff_type, int in_channels,
      |                                 [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/options.c:26[m[K:
[01m[Klibavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/resample.c:25[m[K:
[01m[Klibavresample/internal.h:63:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   63 |     enum [01;35m[KAVMixCoeffType[m[K mix_coeff_type;         /**< mixing coefficient type */
      |          [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/internal.h:28[m[K,
                 from [01m[Klibavresample/resample.c:25[m[K:
[01m[Klibavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/resample.c:25[m[K:
[01m[Klibavresample/internal.h:73:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleFilterType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |     enum [01;35m[KAVResampleFilterType[m[K filter_type;      /**< resampling filter type */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/internal.h:28[m[K,
                 from [01m[Klibavresample/resample.c:25[m[K:
[01m[Klibavresample/avresample.h:123:27:[m[K [01;36m[Knote: [m[Kdeclared here
  123 | enum attribute_deprecated [01;36m[KAVResampleFilterType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/resample.c:25[m[K:
[01m[Klibavresample/internal.h:75:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleDitherMethod[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   75 |     enum [01;35m[KAVResampleDitherMethod[m[K dither_method;  /**< dither method          */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/internal.h:28[m[K,
                 from [01m[Klibavresample/resample.c:25[m[K:
[01m[Klibavresample/avresample.h:132:27:[m[K [01;36m[Knote: [m[Kdeclared here
  132 | enum attribute_deprecated [01;36m[KAVResampleDitherMethod[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/resample.c:26[m[K:
[01m[Klibavresample/resample.h:42:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleFilterType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   42 |     enum [01;35m[KAVResampleFilterType[m[K filter_type;
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/internal.h:28[m[K,
                 from [01m[Klibavresample/resample.c:25[m[K:
[01m[Klibavresample/avresample.h:123:27:[m[K [01;36m[Knote: [m[Kdeclared here
  123 | enum attribute_deprecated [01;36m[KAVResampleFilterType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
CC	libavresample/x86/audio_mix_init.o
In file included from [01m[Klibavresample/utils.c:30[m[K:
[01m[Klibavresample/internal.h:63:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   63 |     enum [01;35m[KAVMixCoeffType[m[K mix_coeff_type;         /**< mixing coefficient type */
      |          [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/utils.c:29[m[K:
[01m[Klibavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/utils.c:30[m[K:
[01m[Klibavresample/internal.h:73:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleFilterType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |     enum [01;35m[KAVResampleFilterType[m[K filter_type;      /**< resampling filter type */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/utils.c:29[m[K:
[01m[Klibavresample/avresample.h:123:27:[m[K [01;36m[Knote: [m[Kdeclared here
  123 | enum attribute_deprecated [01;36m[KAVResampleFilterType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/utils.c:30[m[K:
[01m[Klibavresample/internal.h:75:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleDitherMethod[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   75 |     enum [01;35m[KAVResampleDitherMethod[m[K dither_method;  /**< dither method          */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/utils.c:29[m[K:
[01m[Klibavresample/avresample.h:132:27:[m[K [01;36m[Knote: [m[Kdeclared here
  132 | enum attribute_deprecated [01;36m[KAVResampleDitherMethod[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/utils.c:33[m[K:
[01m[Klibavresample/audio_mix.h:55:33:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   55 |                            enum [01;35m[KAVMixCoeffType[m[K coeff_type, int in_channels,
      |                                 [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/utils.c:29[m[K:
[01m[Klibavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/utils.c:34[m[K:
[01m[Klibavresample/resample.h:42:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleFilterType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   42 |     enum [01;35m[KAVResampleFilterType[m[K filter_type;
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/utils.c:29[m[K:
[01m[Klibavresample/avresample.h:123:27:[m[K [01;36m[Knote: [m[Kdeclared here
  123 | enum attribute_deprecated [01;36m[KAVResampleFilterType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/utils.c:[m[K In function '[01m[Kavresample_open[m[K':
[01m[Klibavresample/utils.c:40:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_is_open[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   40 |     [01;35m[Kif[m[K (avresample_is_open(avr)) {
      |     [01;35m[K^~[m[K
In file included from [01m[Klibavresample/utils.c:29[m[K:
[01m[Klibavresample/avresample.h:226:5:[m[K [01;36m[Knote: [m[Kdeclared here
  226 | int [01;36m[Kavresample_is_open[m[K(AVAudioResampleContext *avr);
      |     [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/utils.c:253:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_close[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  253 |     [01;35m[Kavresample_close[m[K(avr);
      |     [01;35m[K^~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/utils.c:29[m[K:
[01m[Klibavresample/avresample.h:245:6:[m[K [01;36m[Knote: [m[Kdeclared here
  245 | void [01;36m[Kavresample_close[m[K(AVAudioResampleContext *avr);
      |      [01;36m[K^~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/utils.c:[m[K In function '[01m[Kavresample_free[m[K':
[01m[Klibavresample/utils.c:282:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_close[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  282 |     [01;35m[Kavresample_close[m[K(*avr);
      |     [01;35m[K^~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/utils.c:262:6:[m[K [01;36m[Knote: [m[Kdeclared here
  262 | void [01;36m[Kavresample_close[m[K(AVAudioResampleContext *avr)
      |      [01;36m[K^~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/utils.c:[m[K In function '[01m[Kavresample_config[m[K':
[01m[Klibavresample/utils.c:507:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_is_open[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  507 |     [01;35m[Kif[m[K (avresample_is_open(avr)) {
      |     [01;35m[K^~[m[K
[01m[Klibavresample/utils.c:257:5:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | int [01;36m[Kavresample_is_open[m[K(AVAudioResampleContext *avr)
      |     [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/utils.c:508:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_close[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  508 |         [01;35m[Kavresample_close[m[K(avr);
      |         [01;35m[K^~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/utils.c:262:6:[m[K [01;36m[Knote: [m[Kdeclared here
  262 | void [01;36m[Kavresample_close[m[K(AVAudioResampleContext *avr)
      |      [01;36m[K^~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/utils.c:[m[K In function '[01m[Kconvert_frame[m[K':
[01m[Klibavresample/utils.c:570:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_convert[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  570 |     [01;35m[Kret[m[K = avresample_convert(avr, out_data, out_linesize,
      |     [01;35m[K^~~[m[K
[01m[Klibavresample/utils.c:330:25:[m[K [01;36m[Knote: [m[Kdeclared here
  330 | int attribute_align_arg [01;36m[Kavresample_convert[m[K(AVAudioResampleContext *avr,
      |                         [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/utils.c:[m[K In function '[01m[Kavresample_convert_frame[m[K':
[01m[Klibavresample/utils.c:608:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_is_open[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  608 |     [01;35m[Kif[m[K (!avresample_is_open(avr)) {
      |     [01;35m[K^~[m[K
[01m[Klibavresample/utils.c:257:5:[m[K [01;36m[Knote: [m[Kdeclared here
  257 | int [01;36m[Kavresample_is_open[m[K(AVAudioResampleContext *avr)
      |     [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/utils.c:609:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_config[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  609 |         [01;35m[Kif[m[K ((ret = avresample_config(avr, out, in)) < 0)
      |         [01;35m[K^~[m[K
[01m[Klibavresample/utils.c:505:5:[m[K [01;36m[Knote: [m[Kdeclared here
  505 | int [01;36m[Kavresample_config[m[K(AVAudioResampleContext *avr, AVFrame *out, AVFrame *in)
      |     [01;36m[K^~~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/utils.c:611:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_open[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  611 |         [01;35m[Kif[m[K ((ret = avresample_open(avr)) < 0)
      |         [01;35m[K^~[m[K
[01m[Klibavresample/utils.c:36:5:[m[K [01;36m[Knote: [m[Kdeclared here
   36 | int [01;36m[Kavresample_open[m[K(AVAudioResampleContext *avr)
      |     [01;36m[K^~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/utils.c:622:13:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_get_out_samples[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  622 |             [01;35m[Kout[m[K->nb_samples = avresample_get_out_samples(avr, in->nb_samples);
      |             [01;35m[K^~~[m[K
In file included from [01m[Klibavresample/utils.c:29[m[K:
[01m[Klibavresample/avresample.h:403:5:[m[K [01;36m[Knote: [m[Kdeclared here
  403 | int [01;36m[Kavresample_get_out_samples[m[K(AVAudioResampleContext *avr, int in_nb_samples);
      |     [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/utils.c:625:21:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_close[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  625 |                     [01;35m[Kavresample_close[m[K(avr);
      |                     [01;35m[K^~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/utils.c:262:6:[m[K [01;36m[Knote: [m[Kdeclared here
  262 | void [01;36m[Kavresample_close[m[K(AVAudioResampleContext *avr)
      |      [01;36m[K^~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/utils.c:[m[K In function '[01m[Kavresample_get_out_samples[m[K':
[01m[Klibavresample/utils.c:755:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_get_delay[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  755 |     [01;35m[Kint64_t[m[K samples = avresample_get_delay(avr) + (int64_t)in_nb_samples;
      |     [01;35m[K^~~~~~~[m[K
In file included from [01m[Klibavresample/utils.c:29[m[K:
[01m[Klibavresample/avresample.h:473:5:[m[K [01;36m[Knote: [m[Kdeclared here
  473 | int [01;36m[Kavresample_get_delay[m[K(AVAudioResampleContext *avr);
      |     [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/utils.c:764:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_available[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  764 |     [01;35m[Ksamples[m[K += avresample_available(avr);
      |     [01;35m[K^~~~~~~[m[K
[01m[Klibavresample/utils.c:748:5:[m[K [01;36m[Knote: [m[Kdeclared here
  748 | int [01;36m[Kavresample_available[m[K(AVAudioResampleContext *avr)
      |     [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
X86ASM	libavresample/x86/dither.o
CC	libavresample/x86/dither_init.o
STRIP	libavresample/x86/dither.o
skipping strip -x libavresample/x86/dither.o
GEN	libavdevice/libavdevice.pc
X86ASM	libavresample/x86/audio_convert.o
GEN	libavfilter/libavfilter.pc
GEN	libavformat/libavformat.pc
In file included from [01m[K./libavresample/audio_convert.h:26[m[K,
                 from [01m[Klibavresample/x86/audio_convert_init.c:24[m[K:
[01m[K./libavresample/internal.h:63:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   63 |     enum [01;35m[KAVMixCoeffType[m[K mix_coeff_type;         /**< mixing coefficient type */
      |          [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/audio_convert.h:25[m[K,
                 from [01m[Klibavresample/x86/audio_convert_init.c:24[m[K:
[01m[K./libavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/audio_convert.h:26[m[K,
                 from [01m[Klibavresample/x86/audio_convert_init.c:24[m[K:
[01m[K./libavresample/internal.h:73:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleFilterType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |     enum [01;35m[KAVResampleFilterType[m[K filter_type;      /**< resampling filter type */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/audio_convert.h:25[m[K,
                 from [01m[Klibavresample/x86/audio_convert_init.c:24[m[K:
[01m[K./libavresample/avresample.h:123:27:[m[K [01;36m[Knote: [m[Kdeclared here
  123 | enum attribute_deprecated [01;36m[KAVResampleFilterType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/audio_convert.h:26[m[K,
                 from [01m[Klibavresample/x86/audio_convert_init.c:24[m[K:
[01m[K./libavresample/internal.h:75:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleDitherMethod[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   75 |     enum [01;35m[KAVResampleDitherMethod[m[K dither_method;  /**< dither method          */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/audio_convert.h:25[m[K,
                 from [01m[Klibavresample/x86/audio_convert_init.c:24[m[K:
[01m[K./libavresample/avresample.h:132:27:[m[K [01;36m[Knote: [m[Kdeclared here
  132 | enum attribute_deprecated [01;36m[KAVResampleDitherMethod[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
GEN	libavcodec/libavcodec.pc
STRIP	libswresample/x86/audio_convert.o
skipping strip -x libswresample/x86/audio_convert.o
GEN	libavresample/libavresample.pc
GEN	libpostproc/libpostproc.pc
GEN	libswresample/libswresample.pc
GEN	libswscale/libswscale.pc
GEN	libavutil/libavutil.pc
HOSTCC	doc/print_options.o
CC	fftools/ffmpeg_opt.o
CC	fftools/ffmpeg_filter.o
In file included from [01m[K./libavresample/audio_mix.h:28[m[K,
                 from [01m[Klibavresample/x86/audio_mix_init.c:24[m[K:
[01m[K./libavresample/internal.h:63:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   63 |     enum [01;35m[KAVMixCoeffType[m[K mix_coeff_type;         /**< mixing coefficient type */
      |          [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/audio_mix.h:27[m[K,
                 from [01m[Klibavresample/x86/audio_mix_init.c:24[m[K:
[01m[K./libavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/audio_mix.h:28[m[K,
                 from [01m[Klibavresample/x86/audio_mix_init.c:24[m[K:
[01m[K./libavresample/internal.h:73:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleFilterType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |     enum [01;35m[KAVResampleFilterType[m[K filter_type;      /**< resampling filter type */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/audio_mix.h:27[m[K,
                 from [01m[Klibavresample/x86/audio_mix_init.c:24[m[K:
[01m[K./libavresample/avresample.h:123:27:[m[K [01;36m[Knote: [m[Kdeclared here
  123 | enum attribute_deprecated [01;36m[KAVResampleFilterType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/audio_mix.h:28[m[K,
                 from [01m[Klibavresample/x86/audio_mix_init.c:24[m[K:
[01m[K./libavresample/internal.h:75:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleDitherMethod[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   75 |     enum [01;35m[KAVResampleDitherMethod[m[K dither_method;  /**< dither method          */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/audio_mix.h:27[m[K,
                 from [01m[Klibavresample/x86/audio_mix_init.c:24[m[K:
[01m[K./libavresample/avresample.h:132:27:[m[K [01;36m[Knote: [m[Kdeclared here
  132 | enum attribute_deprecated [01;36m[KAVResampleDitherMethod[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/x86/audio_mix_init.c:24[m[K:
[01m[K./libavresample/audio_mix.h:55:33:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   55 |                            enum [01;35m[KAVMixCoeffType[m[K coeff_type, int in_channels,
      |                                 [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/audio_mix.h:27[m[K,
                 from [01m[Klibavresample/x86/audio_mix_init.c:24[m[K:
[01m[K./libavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
CC	fftools/ffmpeg_hw.o
In file included from [01m[K./libavresample/audio_data.h:30[m[K,
                 from [01m[K./libavresample/dither.h:25[m[K,
                 from [01m[Klibavresample/x86/dither_init.c:24[m[K:
[01m[K./libavresample/internal.h:63:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVMixCoeffType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   63 |     enum [01;35m[KAVMixCoeffType[m[K mix_coeff_type;         /**< mixing coefficient type */
      |          [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/dither.h:24[m[K,
                 from [01m[Klibavresample/x86/dither_init.c:24[m[K:
[01m[K./libavresample/avresample.h:112:27:[m[K [01;36m[Knote: [m[Kdeclared here
  112 | enum attribute_deprecated [01;36m[KAVMixCoeffType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/audio_data.h:30[m[K,
                 from [01m[K./libavresample/dither.h:25[m[K,
                 from [01m[Klibavresample/x86/dither_init.c:24[m[K:
[01m[K./libavresample/internal.h:73:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleFilterType[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   73 |     enum [01;35m[KAVResampleFilterType[m[K filter_type;      /**< resampling filter type */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/dither.h:24[m[K,
                 from [01m[Klibavresample/x86/dither_init.c:24[m[K:
[01m[K./libavresample/avresample.h:123:27:[m[K [01;36m[Knote: [m[Kdeclared here
  123 | enum attribute_deprecated [01;36m[KAVResampleFilterType[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/audio_data.h:30[m[K,
                 from [01m[K./libavresample/dither.h:25[m[K,
                 from [01m[Klibavresample/x86/dither_init.c:24[m[K:
[01m[K./libavresample/internal.h:75:10:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleDitherMethod[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   75 |     enum [01;35m[KAVResampleDitherMethod[m[K dither_method;  /**< dither method          */
      |          [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/dither.h:24[m[K,
                 from [01m[Klibavresample/x86/dither_init.c:24[m[K:
[01m[K./libavresample/avresample.h:132:27:[m[K [01;36m[Knote: [m[Kdeclared here
  132 | enum attribute_deprecated [01;36m[KAVResampleDitherMethod[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/x86/dither_init.c:24[m[K:
[01m[K./libavresample/dither.h:91:30:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleDitherMethod[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   91 |                         enum [01;35m[KAVResampleDitherMethod[m[K method);
      |                              [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/dither.h:24[m[K,
                 from [01m[Klibavresample/x86/dither_init.c:24[m[K:
[01m[K./libavresample/avresample.h:132:27:[m[K [01;36m[Knote: [m[Kdeclared here
  132 | enum attribute_deprecated [01;36m[KAVResampleDitherMethod[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/x86/dither_init.c:35:38:[m[K [01;35m[Kwarning: [m[K'[01m[KAVResampleDitherMethod[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
   35 |                                 enum [01;35m[KAVResampleDitherMethod[m[K method)
      |                                      [01;35m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[K./libavresample/dither.h:24[m[K,
                 from [01m[Klibavresample/x86/dither_init.c:24[m[K:
[01m[K./libavresample/avresample.h:132:27:[m[K [01;36m[Knote: [m[Kdeclared here
  132 | enum attribute_deprecated [01;36m[KAVResampleDitherMethod[m[K {
      |                           [01;36m[K^~~~~~~~~~~~~~~~~~~~~~[m[K
CC	fftools/cmdutils.o
STRIP	libavresample/x86/audio_convert.o
skipping strip -x libavresample/x86/audio_convert.o
CC	fftools/ffmpeg.o
CC	fftools/ffmpeg_qsv.o
[01m[Kfftools/ffmpeg_opt.c:[m[K In function '[01m[Kopen_output_file[m[K':
[01m[Kfftools/ffmpeg_opt.c:2451:13:[m[K [01;35m[Kwarning: [m[K'[01m[Kcodec[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
 2451 |             [01;35m[Kif[m[K (av_opt_set(ost->st->codec, "flags", e->value, 0) < 0)
      |             [01;35m[K^~[m[K
In file included from [01m[Kfftools/cmdutils.h:30[m[K,
                 from [01m[Kfftools/ffmpeg.h:28[m[K,
                 from [01m[Kfftools/ffmpeg_opt.c:24[m[K:
[01m[K./libavformat/avformat.h:888:21:[m[K [01;36m[Knote: [m[Kdeclared here
  888 |     AVCodecContext *[01;36m[Kcodec[m[K;
      |                     [01;36m[K^~~~~[m[K
CC	fftools/ffplay.o
[01m[Kfftools/cmdutils.c:[m[K In function '[01m[Kopt_default[m[K':
[01m[Kfftools/cmdutils.c:549:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_get_class[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  549 |     [01;35m[Kconst[m[K AVClass *rc = avresample_get_class();
      |     [01;35m[K^~~~~[m[K
In file included from [01m[Kfftools/cmdutils.c:37[m[K:
[01m[K./libavresample/avresample.h:183:16:[m[K [01;36m[Knote: [m[Kdeclared here
  183 | const AVClass *[01;36m[Kavresample_get_class[m[K(void);
      |                [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[Kfftools/cmdutils.c:[m[K In function '[01m[Kprint_all_libs_info[m[K':
[01m[Kfftools/cmdutils.c:1137:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_version[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
 1137 |     [01;35m[KPRINT_LIB_INFO[m[K(avresample, AVRESAMPLE, flags, level);
      |     [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Kfftools/cmdutils.c:37[m[K:
[01m[K./libavresample/avresample.h:148:10:[m[K [01;36m[Knote: [m[Kdeclared here
  148 | unsigned [01;36m[Kavresample_version[m[K(void);
      |          [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Kfftools/cmdutils.c:1137:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_configuration[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
 1137 |     [01;35m[KPRINT_LIB_INFO[m[K(avresample, AVRESAMPLE, flags, level);
      |     [01;35m[K^~~~~~~~~~~~~~[m[K
In file included from [01m[Kfftools/cmdutils.c:37[m[K:
[01m[K./libavresample/avresample.h:158:13:[m[K [01;36m[Knote: [m[Kdeclared here
  158 | const char *[01;36m[Kavresample_configuration[m[K(void);
      |             [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
CC	fftools/ffprobe.o
CC	tools/qt-faststart.o
X86ASM	libavresample/x86/audio_mix.o
GEN	libavdevice/libavdevice.ver
GEN	libavfilter/libavfilter.ver
GEN	libswscale/libswscale.ver
GEN	libavutil/libavutil.ver
GEN	libpostproc/libpostproc.ver
GEN	libavformat/libavformat.ver
HOSTLD	libavcodec/sinewin_fixed_tablegen
HOSTLD	libavcodec/aacps_fixed_tablegen
[01m[Kfftools/ffmpeg.c:[m[K In function '[01m[Kinit_input_stream[m[K':
[01m[Kfftools/ffmpeg.c:2963:9:[m[K [01;35m[Kwarning: [m[K'[01m[Kthread_safe_callbacks[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
 2963 |         [01;35m[Kist[m[K->dec_ctx->thread_safe_callbacks = 1;
      |         [01;35m[K^~~[m[K
In file included from [01m[K./libavformat/avformat.h:312[m[K,
                 from [01m[Kfftools/ffmpeg.c:43[m[K:
[01m[K./libavcodec/avcodec.h:1812:9:[m[K [01;36m[Knote: [m[Kdeclared here
 1812 |     int [01;36m[Kthread_safe_callbacks[m[K;
      |         [01;36m[K^~~~~~~~~~~~~~~~~~~~~[m[K
HOSTLD	libavcodec/aacps_tablegen
HOSTLD	libavcodec/cbrt_tablegen
HOSTLD	libavcodec/cbrt_fixed_tablegen
X86ASM	libavcodec/x86/vp9itxfm.o
HOSTLD	libavcodec/cos_tablegen
HOSTLD	libavcodec/dv_tablegen
HOSTLD	libavcodec/motionpixels_tablegen
HOSTLD	libavcodec/mpegaudiodec_common_tablegen
HOSTLD	libavcodec/mpegaudio_tablegen
HOSTLD	libavcodec/pcm_tablegen
HOSTLD	libavcodec/qdm2_tablegen
HOSTLD	libavcodec/sinewin_tablegen
GEN	libswresample/libswresample.ver
HOSTLD	doc/print_options
LD	tools/qt-faststart
LD	libavutil/libavutil.so.56
GEN	libavcodec/sinewin_fixed_tables.h
GEN	libavcodec/aacps_fixed_tables.h
GEN	libavcodec/aacps_tables.h
GEN	libavcodec/cbrt_tables.h
GEN	libavcodec/cbrt_fixed_tables.h
GEN	libavcodec/cos_tables.c
GEN	libavcodec/dv_tables.h
GEN	libavcodec/motionpixels_tables.h
GEN	libavcodec/mpegaudiodec_common_tables.h
GEN	libavcodec/mpegaudio_tables.h
GEN	libavcodec/pcm_tables.h
GEN	libavcodec/qdm2_tables.h
GEN	libavcodec/sinewin_tables.h
GENTEXI	doc/avoptions_format.texi
GENTEXI	doc/avoptions_codec.texi
CC	libavcodec/aacdec_fixed.o
CC	libavcodec/aacps_fixed.o
CC	libavcodec/aacps_float.o
CC	libavcodec/cbrt_data.o
STRIP	libavresample/x86/audio_mix.o
skipping strip -x libavresample/x86/audio_mix.o
CC	libavcodec/cbrt_data_fixed.o
CC	libavcodec/cos_tables.o
CC	libavcodec/dvenc.o
CC	libavcodec/motionpixels.o
CC	libavcodec/mpegaudiodec_common.o
CC	libavcodec/mpegaudiodec_fixed.o
CC	libavcodec/mpegaudiodec_float.o
CC	libavcodec/pcm.o
CC	libavcodec/qdm2.o
CC	libavcodec/sinewin.o
GEN	libavresample/libavresample.ver
POD	doc/ffmpeg.pod
POD	doc/ffplay.pod
POD	doc/ffprobe.pod
POD	doc/ffmpeg-all.pod
POD	doc/ffplay-all.pod
POD	doc/ffprobe-all.pod
POD	doc/ffmpeg-utils.pod
POD	doc/ffmpeg-scaler.pod
POD	doc/ffmpeg-resampler.pod
POD	doc/ffmpeg-codecs.pod
POD	doc/ffmpeg-bitstream-filters.pod
POD	doc/ffmpeg-formats.pod
POD	doc/ffmpeg-protocols.pod
POD	doc/ffmpeg-devices.pod
POD	doc/libavutil.pod
POD	doc/ffmpeg-filters.pod
POD	doc/libswscale.pod
POD	doc/libswresample.pod
POD	doc/libavcodec.pod
POD	doc/libavformat.pod
POD	doc/libavdevice.pod
POD	doc/libavfilter.pod
MAN	doc/ffmpeg.1
MAN	doc/ffplay.1
MAN	doc/ffprobe.1
MAN	doc/ffplay-all.1
MAN	doc/ffprobe-all.1
MAN	doc/ffmpeg-utils.1
MAN	doc/ffmpeg-scaler.1
MAN	doc/ffmpeg-resampler.1
MAN	doc/ffmpeg-codecs.1
MAN	doc/ffmpeg-bitstream-filters.1
MAN	doc/ffmpeg-formats.1
MAN	doc/ffmpeg-protocols.1
MAN	doc/ffmpeg-devices.1
MAN	doc/ffmpeg-filters.1
MAN	doc/libavutil.3
MAN	doc/libswscale.3
MAN	doc/libswresample.3
MAN	doc/libavcodec.3
MAN	doc/libavformat.3
MAN	doc/libavdevice.3
MAN	doc/libavfilter.3
MAN	doc/ffmpeg-all.1
STRIP	libavcodec/x86/vp9itxfm.o
skipping strip -x libavcodec/x86/vp9itxfm.o
GEN	libavcodec/libavcodec.ver
LD	libswscale/libswscale.so.5
LD	libpostproc/libpostproc.so.55
LD	libswresample/libswresample.so.3
LD	libavresample/libavresample.so.4
LD	libavcodec/libavcodec.so.58
In function '[01m[Kxchg_mb_border[m[K',
    inlined from '[01m[Kintra_predict[m[K' at [01m[Klibavcodec/vp8.c:1680:9[m[K,
    inlined from '[01m[Kdecode_mb_row_no_filter[m[K' at [01m[Klibavcodec/vp8.c:2444:13[m[K,
    inlined from '[01m[Kvp7_decode_mb_row_no_filter[m[K' at [01m[Klibavcodec/vp8.c:2496:12[m[K:
[01m[Klibavcodec/vp8.c:1578:9:[m[K [01;35m[Kwarning: [m[Kwriting 8 bytes into a region of size 0 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overflow=-Wstringop-overflow=]8;;[m[K]
 1578 |         XCHG(top_border + 32, src_y + 16, 1);
      |         [01;35m[K^[m[K
In function '[01m[Kxchg_mb_border[m[K',
    inlined from '[01m[Kintra_predict[m[K' at [01m[Klibavcodec/vp8.c:1780:9[m[K,
    inlined from '[01m[Kdecode_mb_row_no_filter[m[K' at [01m[Klibavcodec/vp8.c:2444:13[m[K,
    inlined from '[01m[Kvp7_decode_mb_row_no_filter[m[K' at [01m[Klibavcodec/vp8.c:2496:12[m[K:
[01m[Klibavcodec/vp8.c:1578:9:[m[K [01;35m[Kwarning: [m[Kwriting 8 bytes into a region of size 0 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overflow=-Wstringop-overflow=]8;;[m[K]
 1578 |         XCHG(top_border + 32, src_y + 16, 1);
      |         [01;35m[K^[m[K
In function '[01m[Kxchg_mb_border[m[K',
    inlined from '[01m[Kintra_predict[m[K' at [01m[Klibavcodec/vp8.c:1680:9[m[K,
    inlined from '[01m[Kdecode_mb_row_no_filter[m[K' at [01m[Klibavcodec/vp8.c:2444:13[m[K,
    inlined from '[01m[Kvp8_decode_mb_row_no_filter[m[K' at [01m[Klibavcodec/vp8.c:2502:12[m[K:
[01m[Klibavcodec/vp8.c:1578:9:[m[K [01;35m[Kwarning: [m[Kwriting 8 bytes into a region of size 0 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overflow=-Wstringop-overflow=]8;;[m[K]
 1578 |         XCHG(top_border + 32, src_y + 16, 1);
      |         [01;35m[K^[m[K
In function '[01m[Kxchg_mb_border[m[K',
    inlined from '[01m[Kintra_predict[m[K' at [01m[Klibavcodec/vp8.c:1780:9[m[K,
    inlined from '[01m[Kdecode_mb_row_no_filter[m[K' at [01m[Klibavcodec/vp8.c:2444:13[m[K,
    inlined from '[01m[Kvp8_decode_mb_row_no_filter[m[K' at [01m[Klibavcodec/vp8.c:2502:12[m[K:
[01m[Klibavcodec/vp8.c:1578:9:[m[K [01;35m[Kwarning: [m[Kwriting 8 bytes into a region of size 0 [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overflow=-Wstringop-overflow=]8;;[m[K]
 1578 |         XCHG(top_border + 32, src_y + 16, 1);
      |         [01;35m[K^[m[K
LD	libavformat/libavformat.so.58
LD	libavfilter/libavfilter.so.7
LD	libavdevice/libavdevice.so.58
LD	ffmpeg_g
LD	ffplay_g
LD	ffprobe_g
CP	ffplay
STRIP	ffplay
skipping strip ffplay
CP	ffprobe
STRIP	ffprobe
skipping strip ffprobe
CP	ffmpeg
STRIP	ffmpeg
skipping strip ffmpeg
rm doc/ffprobe-all.pod doc/libavformat.pod doc/libavcodec.pod doc/libavdevice.pod doc/ffmpeg-filters.pod doc/ffmpeg-all.pod doc/ffmpeg-scaler.pod doc/libavutil.pod doc/ffmpeg-resampler.pod doc/ffmpeg-formats.pod doc/ffplay.pod doc/libavfilter.pod doc/ffmpeg-codecs.pod doc/ffmpeg.pod doc/libswresample.pod doc/ffmpeg-utils.pod doc/ffmpeg-devices.pod doc/libswscale.pod doc/ffmpeg-bitstream-filters.pod doc/ffplay-all.pod doc/ffprobe.pod doc/ffmpeg-protocols.pod
@nix { "action": "setPhase", "phase": "checkPhase" }
running tests
GEN	tests/pixfmts.mak
CC	tools/enum_options.o
CC	tools/trasher.o
CC	tools/uncoded_frame.o
CC	tools/sofa2wavs.o
CC	tools/cws2fws.o
CC	tools/graph2dot.o
CC	tools/zmqsend.o
CC	tools/aviocat.o
CC	tools/ismindex.o
CC	tools/pktdumper.o
CC	tools/probetest.o
CC	tools/seek_print.o
CC	tools/sidxindex.o
CC	tools/venc_data_dump.o
CC	tools/fourcc2pixfmt.o
CC	tools/crypto_bench.o
CC	tools/ffhash.o
CC	tools/ffeval.o
CC	tools/ffescape.o
CC	doc/examples/avio_list_dir.o
CC	doc/examples/avio_reading.o
CC	doc/examples/decode_audio.o
CC	doc/examples/decode_video.o
CC	doc/examples/demuxing_decoding.o
CC	doc/examples/encode_audio.o
CC	doc/examples/encode_video.o
CC	doc/examples/extract_mvs.o
CC	doc/examples/filter_audio.o
CC	doc/examples/filtering_audio.o
CC	doc/examples/filtering_video.o
CC	doc/examples/http_multiclient.o
CC	doc/examples/hw_decode.o
CC	doc/examples/metadata.o
CC	doc/examples/muxing.o
CC	doc/examples/qsvdec.o
CC	doc/examples/remuxing.o
CC	doc/examples/resampling_audio.o
CC	doc/examples/scaling_video.o
CC	doc/examples/transcode_aac.o
CC	doc/examples/transcoding.o
CC	doc/examples/vaapi_encode.o
CC	doc/examples/vaapi_transcode.o
CC	libavdevice/tests/timefilter.o
CC	libavfilter/tests/drawutils.o
AR	libavdevice/libavdevice.a
ar: libavdevice/alldevices.o: plugin needed to handle lto object
ranlib: libavdevice/libavdevice.a(alldevices.o): plugin needed to handle lto object
CC	libavfilter/tests/filtfmts.o
AR	libavfilter/libavfilter.a
ar: libavfilter/aeval.o: plugin needed to handle lto object
CC	libavfilter/tests/formats.o
CC	libavfilter/tests/integral.o
ranlib: libavfilter/libavfilter.a(aeval.o): plugin needed to handle lto object
CC	libavformat/tests/seek.o
AR	libavformat/libavformat.a
ar: libavformat/3dostr.o: plugin needed to handle lto object
ranlib: libavformat/libavformat.a(3dostr.o): plugin needed to handle lto object
CC	libavformat/tests/url.o
CC	libavformat/tests/fifo_muxer.o
CC	libavformat/tests/movenc.o
CC	libavformat/tests/noproxy.o
CC	libavformat/tests/srtp.o
CC	libavcodec/tests/avpacket.o
AR	libavcodec/libavcodec.a
CC	libavcodec/tests/celp_math.o
ar: libavcodec/012v.o: plugin needed to handle lto object
CC	libavcodec/tests/codec_desc.o
ranlib: libavcodec/libavcodec.a(012v.o): plugin needed to handle lto object
CC	libavcodec/tests/htmlsubtitles.o
CC	libavcodec/tests/imgconvert.o
CC	libavcodec/tests/jpeg2000dwt.o
CC	libavcodec/tests/mathops.o
CC	libavcodec/tests/utils.o
CC	libavcodec/tests/cabac.o
CC	libavcodec/tests/avfft.o
CC	libavcodec/tests/fft.o
CC	libavcodec/tests/fft-fixed32.o
CC	libavcodec/tests/golomb.o
CC	libavcodec/tests/dct.o
CC	libavcodec/dctref.o
CC	libavcodec/tests/iirfilter.o
CC	libavcodec/tests/mjpegenc_huffman.o
CC	libavcodec/tests/motion.o
CC	libavcodec/tests/mpeg12framerate.o
CC	libavcodec/tests/h264_levels.o
CC	libavcodec/tests/h265_levels.o
CC	libavcodec/tests/rangecoder.o
CC	libavcodec/tests/snowenc.o
CC	libavresample/tests/avresample.o
AR	libavresample/libavresample.a
CC	libswresample/tests/swresample.o
ar: libavresample/audio_convert.o: plugin needed to handle lto object
ranlib: libavresample/libavresample.a(audio_convert.o): plugin needed to handle lto object
AR	libswresample/libswresample.a
ar: libswresample/audioconvert.o: plugin needed to handle lto object
ranlib: libswresample/libswresample.a(audioconvert.o): plugin needed to handle lto object
CC	libswscale/tests/colorspace.o
AR	libswscale/libswscale.a
ar: libswscale/alphablend.o: plugin needed to handle lto object
CC	libswscale/tests/floatimg_cmp.o
ranlib: libswscale/libswscale.a(alphablend.o): plugin needed to handle lto object
CC	libswscale/tests/pixdesc_query.o
CC	libswscale/tests/swscale.o
CC	libavutil/tests/adler32.o
[01m[Klibavresample/tests/avresample.c:[m[K In function '[01m[Kmain[m[K':
[01m[Klibavresample/tests/avresample.c:250:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_alloc_context[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  250 |     [01;35m[Ks[m[K = avresample_alloc_context();
      |     [01;35m[K^[m[K
In file included from [01m[Klibavresample/tests/avresample.c:34[m[K:
[01m[K./libavresample/avresample.h:194:25:[m[K [01;36m[Knote: [m[Kdeclared here
  194 | AVAudioResampleContext *[01;36m[Kavresample_alloc_context[m[K(void);
      |                         [01;36m[K^~~~~~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/tests/avresample.c:303:29:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_open[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  303 |                             [01;35m[Kret[m[K = avresample_open(s);
      |                             [01;35m[K^~~[m[K
In file included from [01m[Klibavresample/tests/avresample.c:34[m[K:
[01m[K./libavresample/avresample.h:214:5:[m[K [01;36m[Knote: [m[Kdeclared here
  214 | int [01;36m[Kavresample_open[m[K(AVAudioResampleContext *avr);
      |     [01;36m[K^~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/tests/avresample.c:309:29:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_convert[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  309 |                             [01;35m[Kret[m[K = avresample_convert(s, out_data, out_linesize, out_rate * 6,
      |                             [01;35m[K^~~[m[K
In file included from [01m[Klibavresample/tests/avresample.c:34[m[K:
[01m[K./libavresample/avresample.h:451:5:[m[K [01;36m[Knote: [m[Kdeclared here
  451 | int [01;36m[Kavresample_convert[m[K(AVAudioResampleContext *avr, uint8_t **output,
      |     [01;36m[K^~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/tests/avresample.c:319:29:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_get_delay[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  319 |                             [01;35m[Kif[m[K (avresample_get_delay(s) > 0)
      |                             [01;35m[K^~[m[K
In file included from [01m[Klibavresample/tests/avresample.c:34[m[K:
[01m[K./libavresample/avresample.h:473:5:[m[K [01;36m[Knote: [m[Kdeclared here
  473 | int [01;36m[Kavresample_get_delay[m[K(AVAudioResampleContext *avr);
      |     [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/tests/avresample.c:321:40:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_get_delay[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  321 |                                        [01;35m[Kavresample_get_delay[m[K(s));
      |                                        [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/tests/avresample.c:34[m[K:
[01m[K./libavresample/avresample.h:473:5:[m[K [01;36m[Knote: [m[Kdeclared here
  473 | int [01;36m[Kavresample_get_delay[m[K(AVAudioResampleContext *avr);
      |     [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/tests/avresample.c:322:29:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_available[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  322 |                             [01;35m[Kif[m[K (avresample_available(s) > 0)
      |                             [01;35m[K^~[m[K
In file included from [01m[Klibavresample/tests/avresample.c:34[m[K:
[01m[K./libavresample/avresample.h:494:5:[m[K [01;36m[Knote: [m[Kdeclared here
  494 | int [01;36m[Kavresample_available[m[K(AVAudioResampleContext *avr);
      |     [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/tests/avresample.c:324:40:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_available[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  324 |                                        [01;35m[Kavresample_available[m[K(s));
      |                                        [01;35m[K^~~~~~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/tests/avresample.c:34[m[K:
[01m[K./libavresample/avresample.h:494:5:[m[K [01;36m[Knote: [m[Kdeclared here
  494 | int [01;36m[Kavresample_available[m[K(AVAudioResampleContext *avr);
      |     [01;36m[K^~~~~~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/tests/avresample.c:327:29:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_close[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  327 |                             [01;35m[Kavresample_close[m[K(s);
      |                             [01;35m[K^~~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/tests/avresample.c:34[m[K:
[01m[K./libavresample/avresample.h:245:6:[m[K [01;36m[Knote: [m[Kdeclared here
  245 | void [01;36m[Kavresample_close[m[K(AVAudioResampleContext *avr);
      |      [01;36m[K^~~~~~~~~~~~~~~~[m[K
[01m[Klibavresample/tests/avresample.c:340:5:[m[K [01;35m[Kwarning: [m[K'[01m[Kavresample_free[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations]8;;[m[K]
  340 |     [01;35m[Kavresample_free[m[K(&s);
      |     [01;35m[K^~~~~~~~~~~~~~~[m[K
In file included from [01m[Klibavresample/tests/avresample.c:34[m[K:
[01m[K./libavresample/avresample.h:258:6:[m[K [01;36m[Knote: [m[Kdeclared here
  258 | void [01;36m[Kavresample_free[m[K(AVAudioResampleContext **avr);
      |      [01;36m[K^~~~~~~~~~~~~~~[m[K
AR	libavutil/libavutil.a
ar: libavutil/adler32.o: plugin needed to handle lto object
CC	libavutil/tests/aes.o
ranlib: libavutil/libavutil.a(adler32.o): plugin needed to handle lto object
CC	libavutil/tests/aes_ctr.o
CC	libavutil/tests/audio_fifo.o
CC	libavutil/tests/avstring.o
CC	libavutil/tests/base64.o
CC	libavutil/tests/blowfish.o
CC	libavutil/tests/bprint.o
CC	libavutil/tests/cast5.o
CC	libavutil/tests/camellia.o
CC	libavutil/tests/color_utils.o
CC	libavutil/tests/cpu.o
CC	libavutil/tests/crc.o
CC	libavutil/tests/des.o
CC	libavutil/tests/dict.o
CC	libavutil/tests/display.o
CC	libavutil/tests/encryption_info.o
CC	libavutil/tests/error.o
CC	libavutil/tests/eval.o
CC	libavutil/tests/file.o
CC	libavutil/tests/fifo.o
CC	libavutil/tests/hash.o
CC	libavutil/tests/hmac.o
CC	libavutil/tests/hwdevice.o
CC	libavutil/tests/integer.o
CC	libavutil/tests/imgutils.o
CC	libavutil/tests/lfg.o
CC	libavutil/tests/lls.o
CC	libavutil/tests/log.o
CC	libavutil/tests/md5.o
CC	libavutil/tests/murmur3.o
[01m[Klibavutil/tests/md5.c:[m[K In function '[01m[Kmain[m[K':
[01m[Klibavutil/tests/md5.c:41:24:[m[K [01;35m[Kwarning: [m[Kpassing argument 2 of '[01m[Kav_md5_sum[m[K' discards '[01m[Kvolatile[m[K' qualifier from pointer target type [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers]8;;[m[K]
   41 |     av_md5_sum(md5val, [01;35m[Kin[m[K, 1000);
      |                        [01;35m[K^~[m[K
In file included from [01m[Klibavutil/tests/md5.c:22[m[K:
[01m[K./libavutil/md5.h:89:46:[m[K [01;36m[Knote: [m[Kexpected '[01m[Kconst uint8_t *[m[K' {aka '[01m[Kconst unsigned char *[m[K'} but argument is of type '[01m[Kvolatile uint8_t *[m[K' {aka '[01m[Kvolatile unsigned char *[m[K'}
   89 | void av_md5_sum(uint8_t *dst, [01;36m[Kconst uint8_t *src[m[K, const int len);
      |                               [01;36m[K~~~~~~~~~~~~~~~^~~[m[K
[01m[Klibavutil/tests/md5.c:43:24:[m[K [01;35m[Kwarning: [m[Kpassing argument 2 of '[01m[Kav_md5_sum[m[K' discards '[01m[Kvolatile[m[K' qualifier from pointer target type [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers]8;;[m[K]
   43 |     av_md5_sum(md5val, [01;35m[Kin[m[K, 63);
      |                        [01;35m[K^~[m[K
In file included from [01m[Klibavutil/tests/md5.c:22[m[K:
[01m[K./libavutil/md5.h:89:46:[m[K [01;36m[Knote: [m[Kexpected '[01m[Kconst uint8_t *[m[K' {aka '[01m[Kconst unsigned char *[m[K'} but argument is of type '[01m[Kvolatile uint8_t *[m[K' {aka '[01m[Kvolatile unsigned char *[m[K'}
   89 | void av_md5_sum(uint8_t *dst, [01;36m[Kconst uint8_t *src[m[K, const int len);
      |                               [01;36m[K~~~~~~~~~~~~~~~^~~[m[K
[01m[Klibavutil/tests/md5.c:45:24:[m[K [01;35m[Kwarning: [m[Kpassing argument 2 of '[01m[Kav_md5_sum[m[K' discards '[01m[Kvolatile[m[K' qualifier from pointer target type [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers]8;;[m[K]
   45 |     av_md5_sum(md5val, [01;35m[Kin[m[K, 64);
      |                        [01;35m[K^~[m[K
In file included from [01m[Klibavutil/tests/md5.c:22[m[K:
[01m[K./libavutil/md5.h:89:46:[m[K [01;36m[Knote: [m[Kexpected '[01m[Kconst uint8_t *[m[K' {aka '[01m[Kconst unsigned char *[m[K'} but argument is of type '[01m[Kvolatile uint8_t *[m[K' {aka '[01m[Kvolatile unsigned char *[m[K'}
   89 | void av_md5_sum(uint8_t *dst, [01;36m[Kconst uint8_t *src[m[K, const int len);
      |                               [01;36m[K~~~~~~~~~~~~~~~^~~[m[K
[01m[Klibavutil/tests/md5.c:47:24:[m[K [01;35m[Kwarning: [m[Kpassing argument 2 of '[01m[Kav_md5_sum[m[K' discards '[01m[Kvolatile[m[K' qualifier from pointer target type [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers]8;;[m[K]
   47 |     av_md5_sum(md5val, [01;35m[Kin[m[K, 65);
      |                        [01;35m[K^~[m[K
In file included from [01m[Klibavutil/tests/md5.c:22[m[K:
[01m[K./libavutil/md5.h:89:46:[m[K [01;36m[Knote: [m[Kexpected '[01m[Kconst uint8_t *[m[K' {aka '[01m[Kconst unsigned char *[m[K'} but argument is of type '[01m[Kvolatile uint8_t *[m[K' {aka '[01m[Kvolatile unsigned char *[m[K'}
   89 | void av_md5_sum(uint8_t *dst, [01;36m[Kconst uint8_t *src[m[K, const int len);
      |                               [01;36m[K~~~~~~~~~~~~~~~^~~[m[K
[01m[Klibavutil/tests/md5.c:51:24:[m[K [01;35m[Kwarning: [m[Kpassing argument 2 of '[01m[Kav_md5_sum[m[K' discards '[01m[Kvolatile[m[K' qualifier from pointer target type [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers]8;;[m[K]
   51 |     av_md5_sum(md5val, [01;35m[Kin[m[K, 999);
      |                        [01;35m[K^~[m[K
In file included from [01m[Klibavutil/tests/md5.c:22[m[K:
[01m[K./libavutil/md5.h:89:46:[m[K [01;36m[Knote: [m[Kexpected '[01m[Kconst uint8_t *[m[K' {aka '[01m[Kconst unsigned char *[m[K'} but argument is of type '[01m[Kvolatile uint8_t *[m[K' {aka '[01m[Kvolatile unsigned char *[m[K'}
   89 | void av_md5_sum(uint8_t *dst, [01;36m[Kconst uint8_t *src[m[K, const int len);
      |                               [01;36m[K~~~~~~~~~~~~~~~^~~[m[K
CC	libavutil/tests/opt.o
CC	libavutil/tests/pca.o
CC	libavutil/tests/parseutils.o
CC	libavutil/tests/pixdesc.o
CC	libavutil/tests/pixelutils.o
CC	libavutil/tests/pixfmt_best.o
CC	libavutil/tests/random_seed.o
CC	libavutil/tests/rational.o
CC	libavutil/tests/ripemd.o
CC	libavutil/tests/sha.o
CC	libavutil/tests/sha512.o
CC	libavutil/tests/softfloat.o
CC	libavutil/tests/tree.o
CC	libavutil/tests/twofish.o
CC	libavutil/tests/utf8.o
CC	libavutil/tests/xtea.o
CC	libavutil/tests/tea.o
CC	libavutil/tests/cpu_init.o
warning: only a subset of the fate tests will be run because SAMPLES is not specified
LD	tools/enum_options
LD	tools/trasher
LD	tools/uncoded_frame
LD	tools/sofa2wavs
LD	tools/cws2fws
LD	tools/graph2dot
LD	tools/zmqsend
LD	tools/aviocat
LD	tools/ismindex
LD	tools/pktdumper
LD	tools/probetest
LD	tools/seek_print
LD	tools/sidxindex
LD	tools/venc_data_dump
LD	tools/fourcc2pixfmt
LD	tools/crypto_bench
LD	tools/ffhash
LD	tools/ffeval
LD	tools/ffescape
LD	doc/examples/avio_list_dir_g
LD	doc/examples/avio_reading_g
LD	doc/examples/decode_audio_g
LD	doc/examples/decode_video_g
LD	doc/examples/demuxing_decoding_g
LD	doc/examples/encode_audio_g
LD	doc/examples/encode_video_g
LD	doc/examples/extract_mvs_g
LD	doc/examples/filter_audio_g
LD	doc/examples/filtering_audio_g
LD	doc/examples/filtering_video_g
LD	doc/examples/http_multiclient_g
LD	doc/examples/hw_decode_g
LD	doc/examples/metadata_g
LD	doc/examples/muxing_g
LD	doc/examples/qsvdec_g
LD	doc/examples/remuxing_g
LD	doc/examples/resampling_audio_g
LD	doc/examples/scaling_video_g
LD	doc/examples/transcode_aac_g
LD	doc/examples/transcoding_g
LD	doc/examples/vaapi_encode_g
LD	doc/examples/vaapi_transcode_g
LD	libavdevice/tests/timefilter
LD	libavfilter/tests/drawutils
LD	libavfilter/tests/filtfmts
LD	libavfilter/tests/formats
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: /build/timefilter.XfvXow.ltrans0.ltrans.o: in function `main':
<artificial>:(.text.startup+0x241): undefined reference to `ff_timefilter_new'
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x287): undefined reference to `ff_timefilter_update'
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x2e5): undefined reference to `ff_timefilter_destroy'
collect2: error: ld returned 1 exit status
make: *** [ffbuild/library.mak:102: libavdevice/tests/timefilter] Error 1
make: *** Waiting for unfinished jobs....
LD	libavfilter/tests/integral
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: /build/drawutils.R3zRVr.ltrans0.ltrans.o: in function `main':
<artificial>:(.text.startup+0xb2): undefined reference to `ff_draw_init'
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0xdf): undefined reference to `ff_draw_color'
collect2: error: ld returned 1 exit status
make: *** [ffbuild/library.mak:102: libavfilter/tests/drawutils] Error 1
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: /build/filtfmts.s2WgEz.ltrans0.ltrans.o: in function `print_formats':
<artificial>:(.text+0xbe): undefined reference to `avfilter_pad_get_name'
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: <artificial>:(.text+0x186): undefined reference to `avfilter_pad_get_name'
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: <artificial>:(.text+0x254): undefined reference to `avfilter_pad_get_name'
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: <artificial>:(.text+0x2cc): undefined reference to `avfilter_pad_get_name'
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: <artificial>:(.text+0x334): undefined reference to `avfilter_pad_get_name'
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: /build/filtfmts.s2WgEz.ltrans0.ltrans.o:<artificial>:(.text+0x3ac): more undefined references to `avfilter_pad_get_name' follow
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: /build/filtfmts.s2WgEz.ltrans0.ltrans.o: in function `main':
<artificial>:(.text.startup+0x47): undefined reference to `avfilter_graph_alloc'
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x62): undefined reference to `avfilter_get_by_name'
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x87): undefined reference to `avfilter_graph_alloc_filter'
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x9e): undefined reference to `avfilter_init_str'
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0xd6): undefined reference to `avfilter_pad_get_type'
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x11e): undefined reference to `avfilter_pad_get_type'
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x15c): undefined reference to `avfilter_free'
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x164): undefined reference to `avfilter_graph_free'
/nix/store/kmqs0wll31ylwbqkpmlgbjrn6ny3myik-binutils-2.35.1/bin/ld: <artificial>:(.text.startup+0x20d): undefined reference to `ff_default_query_formats'
collect2: error: ld returned 1 exit status
make: *** [ffbuild/library.mak:102: libavfilter/tests/filtfmts] Error 1
```
### Notify maintainers
@codyopel

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.47-hardened1, NixOS, 21.05.20210922.5c8efd0 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.4pre20210908_3c56f62`
 - channels(root): `"nixos-unstable-21.11pre301414.45fc7d4a35c, nixos-21.05.876.60cce7e5e1f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`                                                                                                                                            
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: ffmpeg-full
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139168
