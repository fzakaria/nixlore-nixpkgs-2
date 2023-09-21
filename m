From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: 116.0.5845.179 -> 116.0.5845.187
Date: Thu, 21 Sep 2023 22:15:54 +0000
Message-ID: <254702.c1730371036@nixpkgs.nixlore.dev>
In-Reply-To: <254702@nixpkgs.nixlore.dev>
References: <254702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254702#issuecomment-1730371036
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More evidence:

```
$ nix log /nix/store/0m0ah7634bpd38b98fp7znhcm4brldfh-chromium-unwrapped-117.0.5938.88 | grep third_party/libwebp
[8063/84616] ACTION //third_party/libwebp:gen_libwebp_shim(//build/toolchain/linux/unbundle:default)
[8065/84616] STAMP obj/third_party/libwebp/gen_libwebp_shim.stamp
[8066/84616] STAMP obj/third_party/libwebp/libwebp_shim.stamp
[8067/84616] STAMP obj/third_party/libwebp/libwebp_webp.stamp
[8068/84616] STAMP obj/third_party/libwebp/libwebp.stamp
[31962/84616] ACTION //third_party/libwebp:gen_libwebp_shim(//build/toolchain/linux/unbundle:host)
[31964/84616] STAMP host/obj/third_party/libwebp/gen_libwebp_shim.stamp
[32625/84616] STAMP host/obj/third_party/libwebp/libwebp_shim.stamp
[32626/84616] STAMP host/obj/third_party/libwebp/libwebp_webp.stamp
[32627/84616] STAMP host/obj/third_party/libwebp/libwebp.stamp
```

No evidence of C++ code in third_party/libwebp getting built.
