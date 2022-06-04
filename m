From: "Smaug123" <Smaug123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: mark dotnet unbroken on Darwin
Date: Sat, 04 Jun 2022 09:56:06 +0000
Message-ID: <176000.c1146580594@nixpkgs.nixlore.dev>
In-Reply-To: <176000@nixpkgs.nixlore.dev>
References: <176000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176000#issuecomment-1146580594
X-GitHub-Login: Smaug123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@reckenrode From my limited spelunking, we might not have to do a full rebuild. If you're willing to go through the effort, could you try the sandboxed build with the env var `ICU_DATA` set to a folder that contains `icudt70l.dat`? There's what looks like prior art for a proper fix in https://github.com/NixOS/nixpkgs/commit/e3461ce2590d709e36758866f4f471c26712a513#diff-2fac3552d3301dbb811b2a1ac35e8ea9481a14e0ccef08a29c73d0fc9a357a72R1505 , where someone is simply hosting these `.dat` files somewhere.

Spelunking details follow.

That error message would be https://github.com/dotnet/runtime/blob/b5f9c224e785243944f9aabe56bfe3727649d4ea/src/native/libs/System.Globalization.Native/pal_icushim.c#L379
which is calling [ulocdata_getCLDRVersion](https://unicode-org.github.io/icu-docs/apidoc/dev/icu4c/ulocdata_8h.html#a531ac417c29ba4dace8360d63b0240c0). The broken line is presumably [this one](https://github.com/unicode-org/icu/blob/2dce62892b6b00df02195a35ca09ebd8e082e80f/icu4c/source/i18n/ulocdata.cpp#L270), which calls [ures_openDirect](https://github.com/unicode-org/icu/blob/85705f04e03f9cb41d4406bcd38c3e419eb7889d/icu4c/source/common/uresbund.cpp#L2549), which calls [entryOpenDirect](https://github.com/unicode-org/icu/blob/85705f04e03f9cb41d4406bcd38c3e419eb7889d/icu4c/source/common/uresbund.cpp#L2495), which calls [initEntry](https://github.com/unicode-org/icu/blob/85705f04e03f9cb41d4406bcd38c3e419eb7889d/icu4c/source/common/uresbund.cpp#L810), which calls [res_load](https://github.com/unicode-org/icu/blob/main/icu4c/source/common/uresbund.cpp#L375) with a null path, which calls [u_getDataDirectory](https://github.com/unicode-org/icu/blob/85705f04e03f9cb41d4406bcd38c3e419eb7889d/icu4c/source/common/udata.cpp#L1301), which calls [dataDirectoryInitFn](https://github.com/unicode-org/icu/blob/85705f04e03f9cb41d4406bcd38c3e419eb7889d/icu4c/source/common/putil.cpp#L1414).
