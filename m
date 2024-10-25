From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: remove fixCmakeFiles
Date: Fri, 25 Oct 2024 00:52:48 +0000
Message-ID: <232522.c2436589683@nixpkgs.nixlore.dev>
In-Reply-To: <232522@nixpkgs.nixlore.dev>
References: <232522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232522#issuecomment-2436589683
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After working on https://github.com/NixOS/nixpkgs/pull/346043 and testing https://github.com/NixOS/nixpkgs/pull/349555, I would support undoing at least the `/usr` mangling.

On Darwin, `/usr/include` doesn’t exist, and `/usr/lib` barely contains anything. Using the SDK as a sysroot maps those locations to `$SDKROOT/usr/include` and `$SDKROOT/usr/lib`, but `fixCmakeFiles` interferes with that. The .NET build needs to link against Swift frameworks, so it attempts to add `-L/usr/lib/swift` to the library path, but that gets mangled to `-L/var/empty/lib/swift`, causing the build to fail to link `libswiftFoundation.dylib` after https://github.com/NixOS/nixpkgs/pull/349555.
