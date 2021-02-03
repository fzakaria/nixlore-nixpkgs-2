From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signumone-ks: removing libav_0_8
Date: Wed, 03 Feb 2021 10:41:03 +0000
Message-ID: <111693.r582226518@nixpkgs.nixlore.dev>
In-Reply-To: <111693@nixpkgs.nixlore.dev>
References: <111693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111693#pullrequestreview-582226518
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Actually, it seems like the binaries refer to every possible version of libavcodec and libavformat:
```
autoPatchelfHook could not satisfy dependency libavcodec-ffmpeg.so.56 wanted by /nix/store/2a2rvzsjl2kb16a28i6xgycw45k054p9-signumone-ks-3.1.3/opt/SignumOne-KS/runtime/lib/amd64/libavplugin-ffmpeg-56.so
autoPatchelfHook could not satisfy dependency libavcodec.so.58 wanted by /nix/store/2a2rvzsjl2kb16a28i6xgycw45k054p9-signumone-ks-3.1.3/opt/SignumOne-KS/runtime/lib/amd64/libavplugin-ffmpeg-58.so
autoPatchelfHook could not satisfy dependency libavcodec.so.53 wanted by /nix/store/2a2rvzsjl2kb16a28i6xgycw45k054p9-signumone-ks-3.1.3/opt/SignumOne-KS/runtime/lib/amd64/libavplugin-53.so
autoPatchelfHook could not satisfy dependency libavcodec.so.57 wanted by /nix/store/2a2rvzsjl2kb16a28i6xgycw45k054p9-signumone-ks-3.1.3/opt/SignumOne-KS/runtime/lib/amd64/libavplugin-ffmpeg-57.so
autoPatchelfHook could not satisfy dependency libavcodec.so.56 wanted by /nix/store/2a2rvzsjl2kb16a28i6xgycw45k054p9-signumone-ks-3.1.3/opt/SignumOne-KS/runtime/lib/amd64/libavplugin-56.so
autoPatchelfHook could not satisfy dependency libavcodec.so.55 wanted by /nix/store/2a2rvzsjl2kb16a28i6xgycw45k054p9-signumone-ks-3.1.3/opt/SignumOne-KS/runtime/lib/amd64/libavplugin-55.so
autoPatchelfHook could not satisfy dependency libavcodec.so.54 wanted by /nix/store/2a2rvzsjl2kb16a28i6xgycw45k054p9-signumone-ks-3.1.3/opt/SignumOne-KS/runtime/lib/amd64/libavplugin-54.so
autoPatchelfHook could not satisfy dependency libavformat-ffmpeg.so.56 wanted by /nix/store/2a2rvzsjl2kb16a28i6xgycw45k054p9-signumone-ks-3.1.3/opt/SignumOne-KS/runtime/lib/amd64/libavplugin-ffmpeg-56.so
autoPatchelfHook could not satisfy dependency libasound.so.2 wanted by /nix/store/2a2rvzsjl2kb16a28i6xgycw45k054p9-signumone-ks-3.1.3/opt/SignumOne-KS/runtime/lib/amd64/libjsoundalsa.so
autoPatchelfHook could not satisfy dependency libavformat.so.58 wanted by /nix/store/2a2rvzsjl2kb16a28i6xgycw45k054p9-signumone-ks-3.1.3/opt/SignumOne-KS/runtime/lib/amd64/libavplugin-ffmpeg-58.so
autoPatchelfHook could not satisfy dependency libavformat.so.54 wanted by /nix/store/2a2rvzsjl2kb16a28i6xgycw45k054p9-signumone-ks-3.1.3/opt/SignumOne-KS/runtime/lib/amd64/libavplugin-54.so
autoPatchelfHook could not satisfy dependency libavformat.so.55 wanted by /nix/store/2a2rvzsjl2kb16a28i6xgycw45k054p9-signumone-ks-3.1.3/opt/SignumOne-KS/runtime/lib/amd64/libavplugin-55.so
autoPatchelfHook could not satisfy dependency libavformat.so.56 wanted by /nix/store/2a2rvzsjl2kb16a28i6xgycw45k054p9-signumone-ks-3.1.3/opt/SignumOne-KS/runtime/lib/amd64/libavplugin-56.so
autoPatchelfHook could not satisfy dependency libavformat.so.57 wanted by /nix/store/2a2rvzsjl2kb16a28i6xgycw45k054p9-signumone-ks-3.1.3/opt/SignumOne-KS/runtime/lib/amd64/libavplugin-ffmpeg-57.so
autoPatchelfHook could not satisfy dependency libavformat.so.53 wanted by /nix/store/2a2rvzsjl2kb16a28i6xgycw45k054p9-signumone-ks-3.1.3/opt/SignumOne-KS/runtime/lib/amd64/libavplugin-53.so
```
Hence I assume they are compatible with any version.

Reviewed-by: dotlambda <dotlambda@users.noreply.github.com>
