From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Wed, 17 Jan 2024 12:55:32 +0000
Message-ID: <190129.c1895755871@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1895755871
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failures this time were both timeouts.  The x86_64-darwin one was bulding fsharp, which means it got past the swift compilation it was failing on before.

One of the _previous_ builds had an error like this on aarch64-darwin, which has been building reliably for me:

```
CSC : error AD0001: Analyzer 'Microsoft.NetCore.CSharp.Analyzers.Runtime.CSharpDetectPreviewFeatureAnalyzer' threw an exception of type 'System.NullReferenceException' with message 'Object reference not set to an instance of an object.'. [/private/tmp/nix-build-dotnet-sdk-vmr-8.0.1.drv-7/dotnet-8.0.1/src/source-build-reference-packages/artifacts/source-build/self/src/src/referencePackages/src/system.security.cryptography.protecteddata/6.0.0/System.Security.Cryptography.ProtectedData.6.0.0.csproj::TargetFramework=net6.0]
```

I have seen something like this locally, weeks ago.  I just want to leave the message here in case it comes back.  It may be an upstream issue similar to https://github.com/dotnet/roslyn-analyzers/issues/5802.

Does anyone have any concerns with merging this?
