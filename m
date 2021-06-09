From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tdesktop (telegram desktop): calls don't work on latest unstable (crash)
Date: Wed, 09 Jun 2021 01:51:32 +0000
Message-ID: <126285.c857309193@nixpkgs.nixlore.dev>
In-Reply-To: <126285@nixpkgs.nixlore.dev>
References: <126285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126285#issuecomment-857309193
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I debuged the issue and found that disabling RTC_DCHECK_IS_ON fixes the issue (also building in release but it's autoconf so I'm not touching it)

https://groups.google.com/g/discuss-webrtc/c/2-mNO1w1rv4

```patch
--- a/pkgs/development/libraries/libtgvoip/default.nix
+++ b/pkgs/development/libraries/libtgvoip/default.nix
@@ -21,6 +21,10 @@ stdenv.mkDerivation rec {
   buildInputs = [ openssl libopus alsaLib libpulseaudio ];
   enableParallelBuilding = true;
 
+  postPatch = ''
+    sed "s|#define RTC_DCHECK_IS_ON 1|#define RTC_DCHECK_IS_ON 0|g" -i webrtc_dsp/rtc_base/checks.h
+  '';
+
   meta = {
     description = "VoIP library for Telegram clients";
     license = licenses.unlicense;
```

Another idea which I'm currently working on is libtgvoip upgrade, as it seems that it wasn't updated since forever (1 year) and the new version has CMake, which automatically gets built as arelease build

tdesktop doesn't like the new version
