From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 08 Jan 2024 21:39:48 +0000
Message-ID: <190129.c1881864166@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1881864166
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JamieMagee I've pushed the fix for the race condition I encountered, but your log didn't look like it was hitting it.

> error MSB3073: The command "/build/source/src/source-build-reference-packages/artifacts/source-build/self/src/src/targetPacks/build-il.sh /build/source/src/source-build-reference-packages/artifacts/source-build/self/package-cache/runtime.linux-x64.microsoft.netcore.ilasm/8.0.0-rc.2.23479.6/runtimes/linux-x64/native/ /build/source/src/source-build-reference-packages/artifacts/source-build/self/src/src/targetPacks/ILsrc/netstandard.library.netframework/2.0.1-servicing-26011-01/build/net461/lib/Microsoft.Win32.Primitives.il /build/source/src/source-build-reference-packages/artifacts/source-build/self/src/artifacts/bin/netstandard.library.netframework.2.0.1-servicing-26011-01/pack/build/net461/lib/Microsoft.Win32.Primitives.dll" exited with code 127.

This usually means that `/build/source/src/source-build-reference-packages/artifacts/source-build/self/package-cache/runtime.linux-x64.microsoft.netcore.ilasm/8.0.0-rc.2.23479.6/runtimes/linux-x64/native/ilasm` wasn't patched correctly.

This latest version should have better logging, if you can still reproduce it.
