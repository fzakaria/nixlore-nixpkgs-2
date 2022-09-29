From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: epiphany: no WebGL2 support
Date: Thu, 29 Sep 2022 23:20:47 +0000
Message-ID: <193601.c1262928814@nixpkgs.nixlore.dev>
In-Reply-To: <193601@nixpkgs.nixlore.dev>
References: <193601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193601#issuecomment-1262928814
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WebGL2 should be enabled by default: https://github.com/WebKit/WebKit/blob/d257ea20c5996ada3c009a6a2f4a639f92c0e2ca/Source/cmake/OptionsGTK.cmake#L176

Looking at the WebkitGTK build log, this might be the issue instead:

```
-- Disabling USE_GSTREAMER_TRANSCODER since ENABLE_MEDIA_RECORDER is disabled.
-- Disabling USE_GSTREAMER_WEBRTC since ENABLE_WEB_RTC is disabled.
```

And looks like that is still experimental:

https://github.com/WebKit/WebKit/blob/d257ea20c5996ada3c009a6a2f4a639f92c0e2ca/Source/cmake/OptionsGTK.cmake#L175
