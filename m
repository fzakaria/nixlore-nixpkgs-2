From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zynaddsubfx: use zyn-fusion as default gui module
Date: Sat, 26 Sep 2020 09:27:43 +0000
Message-ID: <91674.c699468670@nixpkgs.nixlore.dev>
In-Reply-To: <91674@nixpkgs.nixlore.dev>
References: <91674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91674#issuecomment-699468670
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was having issues running this with the zest ui under Ardour. The issue is that when using the zest ui, the ZynAddSubFx plugin does a `dlopen` to `libzest.so`. The standalone binary works around this with some `LD_LIBRARY_PATH` trickery, but Ardour falls flat trying to load the plugin, since the `dlopen` fails.

I was able to resolve the issue by forcing `libzest.so` into the rpath of the plugin shared objects with something similar to the snippet below (VST untested, although I'd assume it needs the same fix), although I'm not sure if this is the best way to resolve this issue:
```nix
postFixup = ''
  rp=$(patchelf --print-rpath $out/lib/lv2/ZynAddSubFX.lv2/ZynAddSubFX_ui.so)
  patchelf --set-rpath ${mruby-zest}:$rp $out/lib/lv2/ZynAddSubFX.lv2/ZynAddSubFX_ui.so

  rp=$(patchelf --print-rpath $out/lib/vst/ZynAddSubFX.so)
  patchelf --set-rpath ${mruby-zest}:$rp $out/lib/vst/ZynAddSubFX.so
'';
```
