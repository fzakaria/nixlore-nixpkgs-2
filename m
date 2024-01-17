From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Wed, 17 Jan 2024 15:24:00 +0000
Message-ID: <190129.c1896038862@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1896038862
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually went back and tried to reproduce the `AD0001` crash by rebuilding `source-build-reference-packages` on its own in a loop.  It failed with the same error 2/6 times.  I added a patch to globally disable it, and so far I'm 0/20.

The same diagnostic is disabled in a bunch of places already, citing a crash:
```
src/runtime/eng/CodeAnalysis.src.globalconfig
3:# AD0001: Analyzer threw an exception
4:dotnet_diagnostic.AD0001.severity = warning

src/runtime/eng/CodeAnalysis.test.globalconfig
3:# AD0001: Analyzer threw an exception
4:dotnet_diagnostic.AD0001.severity = none

src/runtime/src/coreclr/System.Private.CoreLib/System.Private.CoreLib.csproj
49:    <!-- AD0001 : https://github.com/dotnet/runtime/issues/90356 -->
50:    <NoWarn>$(NoWarn),0419,0649,CA2249,CA1830;AD0001</NoWarn>

src/runtime/src/coreclr/nativeaot/System.Private.CoreLib/src/System.Private.CoreLib.csproj
4:    <!-- AD0001 : https://github.com/dotnet/runtime/issues/90356 -->
5:    <NoWarn>$(NoWarn);AD0001</NoWarn>

src/runtime/src/mono/System.Private.CoreLib/System.Private.CoreLib.csproj
36:    <!-- AD0001 : https://github.com/dotnet/runtime/issues/90356 -->
37:    <NoWarn>$(NoWarn),0419,0649,AD0001</NoWarn>

[...]
```
just not in `source-build-reference-packages`.

@ofborg build dotnet8Packages.vmr
