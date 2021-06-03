From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix Qt 5.15 on Darwin, make it default
Date: Thu, 03 Jun 2021 20:16:25 +0000
Message-ID: <125548.c854149859@nixpkgs.nixlore.dev>
In-Reply-To: <125548@nixpkgs.nixlore.dev>
References: <125548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125548#issuecomment-854149859
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, so `qt515.full` (more particularly `qt515.qtwebengine`) requires macOS 10.14 SDK (for Metal backend) after all.

Switching to Draft.
```
../../3rdparty/chromium/third_party/skia/src/gpu/mtl/GrMtlUtil.h:23:2: error: Must use at least 10.14 SDK to build Metal backend for MacOS
#error Must use at least 10.14 SDK to build Metal backend for MacOS
In file included from ../../3rdparty/chromium/third_party/skia/src/gpu/mtl/GrMtlGpu.mm:8:
In file included from ../../3rdparty/chromium/third_party/skia/src/gpu/mtl/GrMtlGpu.h:20:
../../3rdparty/chromium/third_party/skia/src/gpu/mtl/GrMtlCommandBuffer.h:47:31: error: no type or protocol named 'MTLEvent'
    void encodeSignalEvent(id<MTLEvent>, uint64_t value) SK_API_AVAILABLE(macos(10.14), ios(12.0));
```
