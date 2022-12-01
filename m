From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bloop: rewrite to build native image instead of downloading
Date: Thu, 01 Dec 2022 01:26:45 +0000
Message-ID: <203844.c1333015625@nixpkgs.nixlore.dev>
In-Reply-To: <203844@nixpkgs.nixlore.dev>
References: <203844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203844#issuecomment-1333015625
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Tomahna  would you mind checking this out when you have a moment? The main benefit is that aarch64 users will get a native launcher (which could be a bit more efficient, and doesn't require an overlay to fall back to the x86 derivation).

Bloop's build does seem to define some customizations:

https://github.com/scalacenter/bloop/blob/cd0b4b94e1c5430c56ce0658a78add4772a434e1/build.sbt#L263-L282

but I was able to build this on all 4 main platforms, and the aarch64-darwin version enabled globally seems to work fine in Metals and CLI usage.

I'm seeing these when building:

```
Warning: Could not resolve coursierapi.internal.jniutils.ApiInternalNativeApi for reflection configuration. Reason: java.lang.ClassNotFoundException: coursierapi.internal.jniutils.ApiInternalNativeApi.
Warning: Could not resolve coursier.jniutils.NativeApi for reflection configuration. Reason: java.lang.ClassNotFoundException: coursier.jniutils.NativeApi.
Warning: Could not resolve coursier.jniutils.DefaultNativeApi for reflection configuration. Reason: java.lang.ClassNotFoundException: coursier.jniutils.DefaultNativeApi.
Warning: Could not resolve coursier.jniutils.LowPriorityNativeApi for reflection configuration. Reason: java.lang.ClassNotFoundException: coursier.jniutils.LowPriorityNativeApi.
```

but I'm not sure if it's going to cause any issues.

If this works, I think we can also port scala-cli to support aarch64-linux users (there are no native binaries published for that platform so far).
