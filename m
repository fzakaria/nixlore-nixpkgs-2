From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Mon, 08 Jan 2024 23:10:37 +0000
Message-ID: <190129.c1881964954@nixpkgs.nixlore.dev>
In-Reply-To: <190129@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#issuecomment-1881964954
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's very strange.  If you're able, it would be nice to test:  `nix-build -A dotnet8Packages.vmr --keep-failed`.  If that succeeds, then maybe try it again after rebasing on master?

If you can manage to get a failure, it should print something like `note: keeping build directory '/var/tmp/nix-build-dotnet-sdk-vmr-8.0.0.drv-7'`.  That will correspond to /build/, so the file you're interested in would be:

`[build dir]/source/src/source-build-reference-packages/artifacts/source-build/self/package-cache/runtime.linux-x64.microsoft.netcore.ilasm/8.0.0-rc.2.23479.6/runtimes/linux-x64/native/ilasm`

If you get that far, I'd be interested in:
- `file [...]/ilasm` for the interpreter
- `readelf -d [...]/ilasm` for the RPATH
- what happens when you try to execute it
