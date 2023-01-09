From: "roblabla" <roblabla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lima-bin: init binary derivation at 0.14.2
Date: Mon, 09 Jan 2023 15:20:26 +0000
Message-ID: <209171.c1375784681@nixpkgs.nixlore.dev>
In-Reply-To: <209171@nixpkgs.nixlore.dev>
References: <209171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209171#issuecomment-1375784681
X-GitHub-Login: roblabla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I checked the `.limactl-wrapped` binary, and indeed, I can see that there are no entitlements embedded in the binary:
```
$ codesign -d --entitlements :- result-nostrip/bin/.limactl-wrapped
Executable=/nix/store/xhi9zmhwqjsjghb9dafajd2igx39rk4p-lima-0.14.2/bin/.limactl-wrapped
Warning: Specifying ':' in the path is deprecated and will not work in a future release
$ codesign -d --entitlements :- result/bin/.limactl-wrapped
Executable=/nix/store/ridj9qx1y39i9m34dzgr0wxp1zws7qgk-lima-0.14.2/bin/.limactl-wrapped
Warning: Specifying ':' in the path is deprecated and will not work in a future release
<?xml version="1.0" encoding="UTF-8"?><!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "https://www.apple.com/DTDs/PropertyList-1.0.dtd"><plist version="1.0"><dict><key>com.apple.security.network.client</key><true/><key>com.apple.security.network.server</key><true/><key>com.apple.security.virtualization</key><true/></dict></plist>
```
The former was generated using `nix build .#lima-bin`, while the later was generated similarly, but adding `dontStrip = true` to the derivation. Both were done on the tip of this PR (d5e7c6c6bed9db97323a90361646d1d28a85bff2).

I'm running this on a macos13 installation. Not sure what I can do to find what's different between our environments.
