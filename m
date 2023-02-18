From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia hardware video decode/CUDA broke
Date: Sat, 18 Feb 2023 21:56:19 +0000
Message-ID: <216628.c1435777571@nixpkgs.nixlore.dev>
In-Reply-To: <216628@nixpkgs.nixlore.dev>
References: <216628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216628#issuecomment-1435777571
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update, seems like adding `/run/opengl-driver/lib` to `LD_LIBRARY_PATH` works.

I don't know how that could be factored into the ffmpeg derivation.

Another update: after checking the ffmpeg derivation, I've seen it uses addOpenGLRunpath, which modifies the binary's RPATH, however, it doesn't seem to be modified at all on my machine:
```console
$ patchelf --print-rpath /nix/store/mk1zd68sbzcb1f2ps3i7fxr6mjypbkv6-ffmpeg-full-5.1.2-lib/lib/libavcodec.so | sed 's/:/\n/g'
/nix/store/mk1zd68sbzcb1f2ps3i7fxr6mjypbkv6-ffmpeg-full-5.1.2-lib/lib
/nix/store/69hpdw7in39k73kylxk5zypwg2rilmm8-libvpx-1.12.0/lib
/nix/store/ryqk1zm0ril6dwr2lmhyz16cva33id74-libwebp-1.3.0/lib
/nix/store/r704x4zmclbn779zm5fzzrfjcck5sr7j-dav1d-1.0.0/lib
/nix/store/c9zm0jddii56xdx4ssc5vww9kb1549sp-librsvg-2.55.1/lib
/nix/store/jzh15bi6zablx3d9s928w3lgqy6and91-glib-2.74.3/lib
/nix/store/vvzy4pkshya199mdgv053f14n0ji332n-cairo-1.16.0/lib
/nix/store/jypnq6vc2xm5ibzq4ygnkfrwak09i594-libaom-3.5.0/lib
/nix/store/c9p6hvd2hyy9ww8f53z02bh1mzmgr0i0-openjpeg-2.5.0/lib
/nix/store/nd0ypxakhgb3ccpa1vjczinjpw9rmp53-libopus-1.3.1/lib
/nix/store/wp4pdqnracd2mjz697sgipqjkcdzqmf8-rav1e-0.6.1/lib
/nix/store/yfc1fza4h6g5sjvash75qdff1jqsf20w-speex-1.2.1/lib
/nix/store/vyd8hsm97nfb31b4lmk22y083v5amzks-svt-av1-1.4.1/lib
/nix/store/xics6c2f0prbskkrmgkwb3ahdz9jffy3-libvorbis-1.3.7/lib
/nix/store/2y9lsfj3wiqy2am0hrb7akmkpkkb5ql0-x264-unstable-2021-06-13-lib/lib
/nix/store/glykwqjgixglzmq162biqsn3al5hwvv7-x265-3.5/lib
/nix/store/fn5apn3y4bby09b5dq8xpx89jxfizah8-openh264-2.3.1/lib
/nix/store/9dz5lmff9ywas225g6cpn34s0wbldnxa-zlib-1.2.13/lib
/nix/store/4jyyqz0gjfyhkyw8i6q475z3j0cj0n4b-libva-2.17.0/lib
/nix/store/5snzfml8y07dfpd0rl1xhliiwrfhxgnh-intel-media-sdk-23.1.0/lib
/nix/store/zmfdjk5v6crf7hx5b8rxmxrwps135n3n-celt-0.11.3/lib
/nix/store/q3b8yjk7hqwv1aw9mkpiil3z1awjqf27-gsm-1.0.20/lib
/nix/store/502zrfyc2agh928111zhwy6959bqd8m0-xz-5.4.1/lib
/nix/store/vc1y73k223mhgqcr639q36rzfqrj49da-lame-3.100-lib/lib
/nix/store/xksijc4njrxg2i6yf97r2chb590fxsly-opencore-amr-0.1.5/lib
/nix/store/i9ds7lcwszl3k3sr1n9cfp34dk1nn2if-libtheora-1.1.1/lib
/nix/store/fraxz4yyyyr7dlsg891iv5188qhgyj33-vo-amrwbenc-0.1.3/lib
/nix/store/9d5n9l9yhr8r4bxcsx417a8bpi3i3403-xavs-55/lib
/nix/store/zmn31wagw80dhvbwx74f8mnjmns2i2zf-xvidcore-1.3.7/lib
/nix/store/lqz6hmd86viw83f9qll2ip87jhb7p1ah-glibc-2.35-224/lib

$ patchelf --print-rpath /nix/store/mk1zd68sbzcb1f2ps3i7fxr6mjypbkv6-ffmpeg-full-5.1.2-lib/lib/libavutil.so | sed 's/:/\n/g'
/nix/store/4jyyqz0gjfyhkyw8i6q475z3j0cj0n4b-libva-2.17.0/lib
/nix/store/0pzxh4laqmk9as01qxmvaih8brlb8wa1-libdrm-2.4.114/lib
/nix/store/5snzfml8y07dfpd0rl1xhliiwrfhxgnh-intel-media-sdk-23.1.0/lib
/nix/store/wb0qjg2yi8glfi3ca6yjr9c0bdfjnn37-ocl-icd-2.3.1/lib
/nix/store/b6dyy0mxd4xhkkimlm0v8g0pbq0qpay5-libX11-1.8.3/lib
/nix/store/57c159m5jlg2vr5573g85wlimdx6w4mq-libvdpau-1.5/lib
/nix/store/lqz6hmd86viw83f9qll2ip87jhb7p1ah-glibc-2.35-224/lib
```

Therefore it doesn't look into `/run/opengl-driver/lib` at all for `libcuda.so.1`.
