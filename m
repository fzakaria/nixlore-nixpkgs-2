From: "theotheroracle" <theotheroracle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CVE-2023-4863 (libwebp heap buffer overflow) tracking
Date: Wed, 13 Sep 2023 02:55:23 +0000
Message-ID: <254798.c1716866829@nixpkgs.nixlore.dev>
In-Reply-To: <254798@nixpkgs.nixlore.dev>
References: <254798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254798#issuecomment-1716866829
X-GitHub-Login: theotheroracle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think one way you could check for vendored webp is with nix-locate, searching for libwebp.so, for example darktable might be vulnerable :
```
darktable.out                                    35,056 x /nix/store/1gzd3ccrpay6gxzcpdgyw32rxbjx14hg-darktable-4.4.1/lib/darktable/plugins/imageio/format/libwebp.so
```

possibly also koreader
```
koreader.out                                    453,256 r /nix/store/v1mbs4f2mi9zcx89b52qf0yajrj5kp27-koreader-2023.04/lib/koreader/libs/libwebp.so.7
```

the full output
```
(wineWowPackages.waylandFull.out)                     0 s /nix/store/z0i5x86ah38yfg72wg4zc1fsgi0q0m96-libwebp-1.3.1/lib/libwebp.so
(wineWowPackages.waylandFull.out)                     0 s /nix/store/z0i5x86ah38yfg72wg4zc1fsgi0q0m96-libwebp-1.3.1/lib/libwebp.so.7
(wineWowPackages.waylandFull.out)               516,292 x /nix/store/z0i5x86ah38yfg72wg4zc1fsgi0q0m96-libwebp-1.3.1/lib/libwebp.so.7.1.7
rigsofrods-bin.out                              420,216 x /nix/store/2gy1acpf7f1rx4q7jwnv2bfnf7qak95f-rigsofrods-bin-2022.12/share/rigsofrods/lib/libwebp.so.6
rigsofrods-bin.out                              420,216 x /nix/store/2gy1acpf7f1rx4q7jwnv2bfnf7qak95f-rigsofrods-bin-2022.12/share/rigsofrods/lib/libwebp.so.6.0.2
(localsend.out)                                       0 s /nix/store/zr6y7jlfryldg25bjvqcrpkqpsln6jrr-localsend-1.10.0-extracted/usr/lib/x86_64-linux-gnu/libwebp.so.7
(localsend.out)                                 428,592 r /nix/store/zr6y7jlfryldg25bjvqcrpkqpsln6jrr-localsend-1.10.0-extracted/usr/lib/x86_64-linux-gnu/libwebp.so.7.1.3
libwebp.out                                           0 s /nix/store/6h8vv9b2i00xzv48a2pm72k90rh26fhi-libwebp-1.3.1/lib/libwebp.so
libwebp.out                                           0 s /nix/store/6h8vv9b2i00xzv48a2pm72k90rh26fhi-libwebp-1.3.1/lib/libwebp.so.7
libwebp.out                                     492,424 x /nix/store/6h8vv9b2i00xzv48a2pm72k90rh26fhi-libwebp-1.3.1/lib/libwebp.so.7.1.7
koreader.out                                    453,256 r /nix/store/v1mbs4f2mi9zcx89b52qf0yajrj5kp27-koreader-2023.04/lib/koreader/libs/libwebp.so.7
(heroic.out)                                          0 s /nix/store/jcwmqv6mx9syrvr6a51km033wzv59swb-heroic-usr-target/lib/libwebp.so
(heroic.out)                                          0 s /nix/store/jcwmqv6mx9syrvr6a51km033wzv59swb-heroic-usr-target/lib/libwebp.so.7
(heroic.out)                                          0 s /nix/store/jcwmqv6mx9syrvr6a51km033wzv59swb-heroic-usr-target/lib/libwebp.so.7.1.7
(heroic.out)                                          0 s /nix/store/4j8r7q0f7q0vfzx87lyy9mj7h3099ik7-heroic-usr-multi/lib/libwebp.so
(heroic.out)                                          0 s /nix/store/4j8r7q0f7q0vfzx87lyy9mj7h3099ik7-heroic-usr-multi/lib/libwebp.so.7
(heroic.out)                                          0 s /nix/store/4j8r7q0f7q0vfzx87lyy9mj7h3099ik7-heroic-usr-multi/lib/libwebp.so.7.1.7
(heroic.out)                                          0 s /nix/store/7safyyman55cnbfb1d0i2pc1q79dxyzi-heroic-fhs/usr/lib32/libwebp.so
(heroic.out)                                          0 s /nix/store/7safyyman55cnbfb1d0i2pc1q79dxyzi-heroic-fhs/usr/lib32/libwebp.so.7
(heroic.out)                                          0 s /nix/store/7safyyman55cnbfb1d0i2pc1q79dxyzi-heroic-fhs/usr/lib32/libwebp.so.7.1.7
(heroic.out)                                          0 s /nix/store/7safyyman55cnbfb1d0i2pc1q79dxyzi-heroic-fhs/usr/lib64/libwebp.so
(heroic.out)                                          0 s /nix/store/7safyyman55cnbfb1d0i2pc1q79dxyzi-heroic-fhs/usr/lib64/libwebp.so.7
(heroic.out)                                          0 s /nix/store/7safyyman55cnbfb1d0i2pc1q79dxyzi-heroic-fhs/usr/lib64/libwebp.so.7.1.7
(golden-cheetah-bin.out)                        424,896 r /nix/store/wpy2vpbkvqa7j4nw9vi93znfckwikl5y-golden-cheetah-3.6-RC4-extracted/lib/libwebp.so.6
darktable.out                                    35,056 x /nix/store/1gzd3ccrpay6gxzcpdgyw32rxbjx14hg-darktable-4.4.1/lib/darktable/plugins/imageio/format/libwebp.so
```
